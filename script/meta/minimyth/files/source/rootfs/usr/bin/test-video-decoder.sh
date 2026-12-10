#!/bin/sh
#
# test-video-decoder.sh - bit-exactness and speed test of a hardware video decoder
#
# Decodes every sample twice, once in software and once with a hwaccel
# (e.g. v4l2request), compares the per-frame MD5 of the decoded pictures and
# measures the hwaccel decode speed. Prints a coloured result table and
# writes it as Markdown. POSIX sh (dash) compatible.
#
# Author: Piotr Oniszczuk <piotr.oniszczuk@gmail.com>
#
# Usage:
#   test-video-decoder.sh [options] [SAMPLES_DIR] [CODEC[,CODEC...]]
#
#   -d DIR      samples directory (default: /usr/local/share/video_samples)
#   -c CODECS   only test these codecs, comma separated (e.g. av1 or h264,hevc)
#   -o DIR      directory for results, logs and the .md report
#   -a HWACCEL  use this hwaccel for all codecs (default: from SOC_CODECS)
#   -n FRAMES   decode only the first FRAMES frames (default 300, 0 = whole file)
#   -t SECONDS  total time limit of one decode (0 = none)
#   -w SECONDS  watchdog: a decode without progress for this long is a
#               decoder hang; it is killed and the next sample is tested
#   -s SOC      use the codec list of SOC instead of the detected one
#   -A          test all codecs, ignore the codec list of the SoC
#   -l          list the samples that would be tested and exit
#   -h          this help
#
#   Positional arguments: a known codec name is taken as the codec filter,
#   anything else as the samples directory.
#
#   Only the codecs listed for the SoC in SOC_CODECS are tested, with the
#   hwaccel given there. The SoC is the last entry of the device tree
#   compatible without its vendor prefix, or the CPU model on x86.
#

SCRIPT_NAME="test-video-decoder.sh"
SCRIPT_VERSION="1.0"
SCRIPT_AUTHOR="Piotr Oniszczuk <piotr.oniszczuk@gmail.com>"
SCRIPT_ID="$SCRIPT_NAME v$SCRIPT_VERSION by $SCRIPT_AUTHOR"

# ---------------------------------------------------------------------------
# Configuration
# ---------------------------------------------------------------------------

# Decoder binaries: SW is the reference, HW is the one run with the hwaccel.
SW_FFMPEG="${SW_FFMPEG:-mythffmpeg}"
HW_FFMPEG="${HW_FFMPEG:-mythffmpeg}"
# ffprobe used to detect codec/resolution/pixel format (first one found).
FFPROBE_CANDIDATES="${FFPROBE:-ffprobe} mythffprobe"

# hwaccel for all codecs; empty: the one of the SoC from SOC_CODECS
HWACCEL="${HWACCEL:-}"
# hwaccel when the SoC has no entry in SOC_CODECS
DEFAULT_HWACCEL="${DEFAULT_HWACCEL:-v4l2request}"
# Extra options of every hwaccel decode (split on spaces)
HWACCEL_OPTS="${HWACCEL_OPTS:-}"   # e.g. "-hwaccel_device /dev/dri/renderD128"
# Output format of the hwaccel for the pure speed run (no download to RAM);
# empty: picked per hwaccel by hw_output_format()
HWACCEL_OUTPUT_FORMAT="${HWACCEL_OUTPUT_FORMAT:-}"
hw_output_format() {
	if [ -n "$HWACCEL_OUTPUT_FORMAT" ]; then echo "$HWACCEL_OUTPUT_FORMAT"; return; fi
	case $1 in
	v4l2request|drm) echo drm_prime ;;
	vaapi|vdpau|cuda|qsv|videotoolbox|vulkan) echo "$1" ;;
	*) ;;                                  # v4l2m2m and others: none
	esac
}

# Default samples directory and the file patterns searched for (recursive)
SAMPLES_DIR="/usr/local/share/video_samples"
FILE_PATTERNS="*.mkv *.mp4 *.webm *.ts *.m2ts *.mts *.mpg *.mpeg *.m2v *.vob
               *.avi *.wmv *.asf *.ivf *.obu *.264 *.h264 *.265 *.hevc *.vc1
               *.mov"

# Codec filter names -> ffprobe codec_name(s)
KNOWN_CODECS="mpeg1 mpeg2 mpeg4 h263 h264 avc hevc h265 vc1 wmv3 vp8 vp9 av1 mjpeg"
codec_names() {
	case $1 in
	mpeg1)     echo "mpeg1video" ;;
	mpeg2)     echo "mpeg2video" ;;
	mpeg4)     echo "mpeg4" ;;
	h263)      echo "h263" ;;
	h264|avc)  echo "h264" ;;
	hevc|h265) echo "hevc" ;;
	vc1)       echo "vc1 wmv3" ;;
	wmv3)      echo "wmv3" ;;
	vp8)       echo "vp8" ;;
	vp9)       echo "vp9" ;;
	av1)       echo "av1" ;;
	mjpeg)     echo "mjpeg" ;;
	*)         return 1 ;;
	esac
}

# Hardware decoder per SoC: "<soc>: <hwaccel>: <codec>[@<hwaccel>],..."
# <soc> is the last device tree compatible entry without the vendor prefix
# ("amlogic,s4" -> s4, "rockchip,rk3588" -> rk3588); on x86, which has no
# device tree, it is the CPU model name from /proc/cpuinfo. It may be a shell
# pattern (rk356*, *N3450*); the first matching line is used.
# <hwaccel> is an ffmpeg -hwaccel (v4l2request, vaapi, vdpau, ...) or
# v4l2m2m for the stateful <codec>_v4l2m2m decoders. A codec decoded with a
# different one than the SoC default gets it after "@" (h264@v4l2m2m).
# Codec names are those of the -c filter. Adjust to what your kernel supports.
SOC_CODECS="
	# Amlogic
	meson-gxbb:  v4l2request: mpeg2,h264,hevc,vp9,vc1
	meson-gxl:   v4l2request: mpeg2,h264,hevc,vp9,vc1
	meson-gxm:   v4l2request: mpeg2,h264,hevc,vp9,vc1
	g12a:        v4l2request: mpeg2,h264,hevc,vp9,vc1
	g12b:        v4l2request: mpeg2,h264,hevc,vp9,vc1
	sm1:         v4l2request: mpeg2,h264,hevc,vp9,vc1
	s4:          v4l2request: mpeg2,h264,hevc,vp9,av1
	sc2:         v4l2request: mpeg2,h264,hevc,vp9,av1
	t7:          v4l2request: mpeg2,h264,hevc,vp9,av1
	s6:          v4l2request: mpeg2,h264,hevc,vp9,av1
	s7:          v4l2request: mpeg2,h264,hevc,vp9,av1
	# Allwinner; H313 boards use the H616 compatible
	sun50i-h6:   v4l2request: mpeg2,h264,hevc,vp8,vp9,vc1
	sun50i-h616: v4l2request: mpeg2,h264,hevc,vp8,vp9,vc1
	sun50i-h618: v4l2request: mpeg2,h264,hevc,vp8,vp9,vc1
	sun55i-a523: v4l2request: mpeg2,h264,hevc,vp8,vp9,vc1
	sun55i-a527: v4l2request: mpeg2,h264,hevc,vp8,vp9,vc1
	sun55i-t527: v4l2request: mpeg2,h264,hevc,vp8,vp9,vc1
	sun55i-h728: v4l2request: mpeg2,h264,hevc,vp8,vp9,vc1
	sun60i-a733: v4l2request: mpeg2,h264,hevc,vp8,vp9,vc1
	# Rockchip
	rk3328:      v4l2request: mpeg2,h264,hevc,vp8,vp9
	rk3399:      v4l2request: mpeg2,h264,hevc,vp8,vp9
	rk3528:      v4l2request: mpeg2,h264,hevc,vp8,vp9
	rk356*:      v4l2request: mpeg2,h264,hevc,vp8,vp9
	rk3576:      v4l2request: h264,hevc,vp9,av1
	rk3588*:     v4l2request: mpeg2,h264,hevc,vp8,vp9,av1
	# Broadcom (Raspberry Pi): H.264 on the stateful rpi_dec decoder
	bcm2837:     v4l2m2m:     h264
	bcm2711:     v4l2request: hevc,h264@v4l2m2m
	bcm2712:     v4l2request: hevc
	# x86: CPU model name
	*i5-*:       vaapi:       mpeg2,h264,vc1
	*Z8500*:     vaapi:       mpeg2,h264,vc1,hevc,vp8
	*N3450*:     vaapi:       mpeg2,h264,vc1,hevc,vp8,vp9
	*E1-2100*:   vaapi:       mpeg2,h264,vc1
	*D2550*:     vdpau:       mpeg2,mpeg4,h264,vc1
"

# Frames per decode (0 = all), timeout of one decode in seconds (0 = none)
MAX_FRAMES="${MAX_FRAMES:-300}"
DECODE_TIMEOUT="${DECODE_TIMEOUT:-600}"

# Watchdog: every decode runs as a separate process; the script checks its
# progress (decoded frame count) every WATCHDOG_INTERVAL seconds (fractions
# allowed; also how soon the end of a decode is noticed). When the
# count does not move for HANG_TIMEOUT seconds the decoder is killed and the
# test result is "decoder hang".
HANG_TIMEOUT="${HANG_TIMEOUT:-30}"
WATCHDOG_INTERVAL="${WATCHDOG_INTERVAL:-0.2}"
# Seconds to wait for the decoder to exit after SIGTERM, then after SIGKILL
KILL_GRACE="${KILL_GRACE:-5}"

# Measure the HW speed in a separate run without frame download and MD5
# (pure decode speed). With 0 the speed of the MD5 run is reported.
SPEED_RUN="${SPEED_RUN:-1}"

# Results
OUT_BASE="${OUT_BASE:-$PWD}"
OUT_DIR=""
KEEP_FRAMEMD5="${KEEP_FRAMEMD5:-1}"

# Colours (bit exact | not bit exact | failed). "Black" is ANSI bright black
# so it stays readable on a dark terminal; use "${ESC}[30m" for pure black.
ESC=$(printf '\033')
C_OK="${ESC}[1;32m"
C_DIFF="${ESC}[1;30m"
C_FAIL="${ESC}[1;31m"
C_HEAD="${ESC}[1m"
C_OFF="${ESC}[0m"
[ -t 1 ] || { C_OK=''; C_DIFF=''; C_FAIL=''; C_HEAD=''; C_OFF=''; }

# Field separator of the internal lists: ASCII unit separator, not
# whitespace, so empty fields survive "read".
SEP=$(printf '\037')

# No pathname expansion anywhere: patterns and option lists are split
# on spaces only.
set -f

# ---------------------------------------------------------------------------
# Logging
# ---------------------------------------------------------------------------

LOG_FILE=""

ts() { date '+%Y-%m-%d %H:%M:%S'; }

log() {
	_level=$1; shift
	_line="$(ts) [$_level] $*"
	[ -n "$LOG_FILE" ] && printf '%s\n' "$_line" >> "$LOG_FILE"
	case $_level in
	ERROR) printf '%s%s%s\n' "$C_FAIL" "$_line" "$C_OFF" >&2 ;;
	WARN)  printf '%s\n' "$_line" >&2 ;;
	DEBUG) ;;
	*)     printf '%s\n' "$_line" ;;
	esac
}
info()  { log INFO "$@"; }
warn()  { log WARN "$@"; }
error() { log ERROR "$@"; }
debug() { log DEBUG "$@"; }
die()   { error "$@"; exit 1; }

# Append the tail of a decoder's stderr to the log
log_tail() {
	[ -n "$LOG_FILE" ] && [ -s "$1" ] || return 0
	tr '\r' '\n' < "$1" | grep -v '^frame=\|^size=\|^$' | tail -n "${2:-15}" |
		sed 's/^/    | /' >> "$LOG_FILE"
}

# ---------------------------------------------------------------------------
# Helpers
# ---------------------------------------------------------------------------

usage() {
	sed -n '3p' "$0" | sed 's/^# //'
	echo "Version $SCRIPT_VERSION, $SCRIPT_AUTHOR"
	echo
	awk '/^# Usage:/ { p = 1 } /^[^#]|^# ---/ { if (p) exit } p' "$0" |
		sed 's/^# \{0,1\}//'
	echo "Known codecs: $KNOWN_CODECS"
	exit "${1:-0}"
}

to_lower() { printf '%s' "$1" | tr '[:upper:]' '[:lower:]'; }

is_codec() {
	[ -n "$1" ] || return 1
	for _c in $(printf '%s' "$1" | tr ',' ' '); do
		codec_names "$_c" > /dev/null || return 1
	done
	return 0
}

# Seconds since the epoch, with fractions where date supports %N
now() {
	_t=$(date +%s.%N 2>/dev/null)
	case $_t in
	*N*|"") date +%s ;;
	*)      echo "$_t" ;;
	esac
}
elapsed() { awk -v a="$1" -v b="$2" 'BEGIN { printf "%.3f", b - a }'; }

dt_read() { [ -r "$1" ] && tr '\0' '\n' < "$1" | sed '/^$/d'; }

is_number() { case $1 in ''|*[!0-9]*) return 1 ;; *) return 0 ;; esac; }

# Is process $1 still running (not gone and not a zombie)?
proc_alive() {
	if [ -r "/proc/$1/stat" ]; then
		_st=$(sed 's/.*) //' "/proc/$1/stat" 2>/dev/null | cut -d ' ' -f 1)
		[ -n "$_st" ] && [ "$_st" != Z ]
	else
		kill -0 "$1" 2>/dev/null
	fi
}

# Wait up to $2 seconds for process $1 to end
wait_gone() {
	_n=$(($2 * 5))
	while [ $_n -gt 0 ] && proc_alive "$1"; do
		sleep 0.2 2>/dev/null || sleep 1
		_n=$((_n - 1))
	done
	! proc_alive "$1"
}

# Kill the decoder process $1; reap it unless it is stuck in the kernel
kill_decoder() {
	kill -TERM "$1" 2>/dev/null
	if ! wait_gone "$1" "$KILL_GRACE"; then
		warn "Decoder pid $1 did not stop on SIGTERM, sending SIGKILL"
		kill -KILL "$1" 2>/dev/null
		if ! wait_gone "$1" "$KILL_GRACE"; then
			_st=$(sed 's/.*) //' "/proc/$1/stat" 2>/dev/null | cut -d ' ' -f 1)
			error "Decoder pid $1 cannot be killed (state ${_st:-?}, stuck in the driver), abandoned"
			STUCK_PIDS="$STUCK_PIDS $1"
			return 1
		fi
	fi
	wait "$1" 2>/dev/null
	return 0
}

# Run one decode as a separate process under the watchdog:
#   run_decode STDERR_LOG PROGRESS_FILE FFMPEG ARGS...
# Sets DEC_RESULT (ok|hang|timeout), DEC_RC (exit code when ok), DEC_TIME
# (wall seconds) and DEC_FPS (ffmpeg's own average decode fps).
DEC_PID=""
STUCK_PIDS=""
run_decode() {
	_log=$1 _prog=$2 _bin=$3
	shift 3
	: > "$_prog"
	_t0=$(now)
	"$_bin" -progress "$_prog" "$@" < /dev/null > /dev/null 2> "$_log" &
	DEC_PID=$!
	debug "Decoder pid $DEC_PID: $_bin $*"

	DEC_RESULT=ok DEC_RC=0
	_start=$(date +%s)
	_last_change=$_start _last_frame="" _f=""
	while proc_alive "$DEC_PID"; do
		sleep "$WATCHDOG_INTERVAL"
		proc_alive "$DEC_PID" || break
		_now=$(date +%s)
		_f=$(sed -n 's/^frame=//p' "$_prog" 2>/dev/null | tail -n 1)
		if [ "$_f" != "$_last_frame" ]; then
			_last_frame=$_f
			_last_change=$_now
		fi
		if [ $((_now - _last_change)) -ge "$HANG_TIMEOUT" ]; then
			DEC_RESULT=hang
			break
		fi
		if [ "$DECODE_TIMEOUT" -gt 0 ] && [ $((_now - _start)) -ge "$DECODE_TIMEOUT" ]; then
			DEC_RESULT=timeout
			break
		fi
	done

	if [ "$DEC_RESULT" = ok ]; then
		wait "$DEC_PID"
		DEC_RC=$?
	else
		warn "Decoder pid $DEC_PID: $DEC_RESULT at frame ${_f:-0}, killing it"
		kill_decoder "$DEC_PID"
		DEC_RC=-1
	fi
	DEC_PID=""
	DEC_TIME=$(elapsed "$_t0" "$(now)")
	# Decode fps as measured by ffmpeg: frames / (out_time / speed), which
	# excludes start-up and the watchdog's polling; else its fps= value
	DEC_FPS=$(awk -F= '
		$1 == "frame" { n = $2 }
		$1 == "fps" { fps = $2 }
		$1 == "out_time_us" { t = $2 }
		$1 == "speed" { sp = $2; sub(/x$/, "", sp) }
		END {
			if (n > 0 && t > 0 && sp + 0 > 0) printf "%.1f", n * sp / (t / 1000000)
			else if (fps + 0 > 0) printf "%.1f", fps
		}' "$_prog" 2>/dev/null)
}

# Last "key=value" of ffmpeg progress output (fps=, speed=, frame=)
ff_stat() {
	tr '\r' '\n' < "$1" | grep -o "$2= *[0-9.]*" | tail -n 1 | sed "s/$2= *//"
}

relname() { printf '%s\n' "${1#"$SAMPLES_DIR"/}"; }

# Shorten a string from the left to at most N characters
short() {
	printf '%s\n' "$1" | awk -v w="$2" \
		'{ if (length($0) > w) print "..." substr($0, length($0) - w + 4); else print }'
}

# ---------------------------------------------------------------------------
# Arguments
# ---------------------------------------------------------------------------

CODEC_FILTER=""
LIST_ONLY=0
SOC_OVERRIDE=""
ALL_CODECS=0

while getopts ":d:c:o:a:n:t:w:s:Alh" opt; do
	case $opt in
	d) SAMPLES_DIR=$OPTARG ;;
	c) CODEC_FILTER=$OPTARG ;;
	o) OUT_DIR=$OPTARG ;;
	a) HWACCEL=$OPTARG ;;
	n) MAX_FRAMES=$OPTARG ;;
	t) DECODE_TIMEOUT=$OPTARG ;;
	w) HANG_TIMEOUT=$OPTARG ;;
	s) SOC_OVERRIDE=$OPTARG ;;
	A) ALL_CODECS=1 ;;
	l) LIST_ONLY=1 ;;
	h) usage 0 ;;
	:) echo "Option -$OPTARG needs an argument" >&2; usage 1 ;;
	*) echo "Unknown option -$OPTARG" >&2; usage 1 ;;
	esac
done
shift $((OPTIND - 1))

for arg in "$@"; do
	if is_codec "$(to_lower "$arg")"; then
		CODEC_FILTER=$arg
	elif [ -d "$arg" ]; then
		SAMPLES_DIR=$arg
	else
		echo "'$arg' is neither a directory nor a known codec" >&2
		usage 1
	fi
done

CODEC_FILTER=$(to_lower "$CODEC_FILTER")
if [ -n "$CODEC_FILTER" ] && ! is_codec "$CODEC_FILTER"; then
	echo "Unknown codec in filter: $CODEC_FILTER" >&2
	usage 1
fi
is_number "$MAX_FRAMES" || { echo "Bad frame count: $MAX_FRAMES" >&2; exit 1; }
is_number "$DECODE_TIMEOUT" || { echo "Bad timeout: $DECODE_TIMEOUT" >&2; exit 1; }
is_number "$HANG_TIMEOUT" && [ "$HANG_TIMEOUT" -gt 0 ] ||
	{ echo "Bad watchdog timeout: $HANG_TIMEOUT" >&2; exit 1; }
[ -d "$SAMPLES_DIR" ] || { echo "No such directory: $SAMPLES_DIR" >&2; exit 1; }
SAMPLES_DIR=$(cd "$SAMPLES_DIR" && pwd -P) || exit 1

# ---------------------------------------------------------------------------
# Setup
# ---------------------------------------------------------------------------

# SoC and device from the device tree
DT=/sys/firmware/devicetree/base
[ -d "$DT" ] || DT=/proc/device-tree
DEV_MODEL=$(dt_read "$DT/model" | head -n 1)
DEV_COMPAT=$(dt_read "$DT/compatible" | paste -sd ' ' -)
SOC_COMPAT=$(dt_read "$DT/compatible" | tail -n 1)
SOC_FAMILY=$(cat /sys/devices/soc0/family 2>/dev/null)
SOC_ID=$(cat /sys/devices/soc0/soc_id 2>/dev/null)
SOC_REV=$(cat /sys/devices/soc0/revision 2>/dev/null)
KERNEL=$(uname -r)

# x86 and other machines without a device tree: the CPU model
CPU_MODEL=""
if [ -z "$SOC_COMPAT" ]; then
	CPU_MODEL=$(sed -n 's/^model name[[:space:]]*:[[:space:]]*//p' /proc/cpuinfo 2>/dev/null | head -n 1)
	[ -z "$DEV_MODEL" ] && DEV_MODEL=$(cat /sys/devices/virtual/dmi/id/product_name 2>/dev/null)
fi

# Device name as a file name prefix: spaces (and slashes) become "-"
DEV_FILE=$(printf '%s' "${DEV_MODEL:-unknown}" | tr ' /' '--')

RUN_ID=$(date '+%Y%m%d-%H%M%S')
[ -n "$OUT_DIR" ] || OUT_DIR="$OUT_BASE/test-video-decoder-$RUN_ID"
if [ "$LIST_ONLY" = 1 ]; then
	WORK_DIR=$(mktemp -d) || exit 1
	trap 'rm -rf "$WORK_DIR"' EXIT
else
	mkdir -p "$OUT_DIR/logs" || { echo "Cannot create $OUT_DIR" >&2; exit 1; }
	WORK_DIR=$OUT_DIR
	LOG_FILE="$OUT_DIR/${DEV_FILE}_test-video-decoder.log"
	MD_FILE="$OUT_DIR/${DEV_FILE}_test-video-decoder-results.md"
	TXT_FILE="$OUT_DIR/${DEV_FILE}_test-video-decoder-results.txt"
	: > "$LOG_FILE"
fi
SAMPLES_LIST="$WORK_DIR/samples.tsv"
RESULTS_LIST="$WORK_DIR/results.tsv"
: > "$SAMPLES_LIST"
: > "$RESULTS_LIST"

on_signal() {
	[ -n "$DEC_PID" ] && kill -KILL "$DEC_PID" 2>/dev/null
	error "Interrupted"
	exit 130
}
trap on_signal INT TERM

[ -n "$LOG_FILE" ] && info "$SCRIPT_ID started, results in $OUT_DIR"

if [ -n "$CPU_MODEL" ]; then
	SOC_DESC="$CPU_MODEL"
else
	SOC_DESC="${SOC_FAMILY:-unknown}"
	[ -n "$SOC_ID" ] && SOC_DESC="$SOC_DESC $SOC_ID"
	[ -n "$SOC_REV" ] && SOC_DESC="$SOC_DESC rev $SOC_REV"
	[ -n "$SOC_COMPAT" ] && SOC_DESC="$SOC_DESC ($SOC_COMPAT)"
fi

echo
printf '%s%s%s\n' "$C_HEAD" "$SCRIPT_ID" "$C_OFF"
echo
printf '%sSoC family :%s %s\n' "$C_HEAD" "$C_OFF" "$SOC_DESC"
printf '%sDevice     :%s %s\n' "$C_HEAD" "$C_OFF" "${DEV_MODEL:-unknown}"
printf '%sKernel     :%s %s\n' "$C_HEAD" "$C_OFF" "$KERNEL"
echo
info "SoC family: $SOC_DESC"
info "Device: ${DEV_MODEL:-unknown}, compatible: ${DEV_COMPAT:-none}"
info "Kernel: $KERNEL"
[ -z "$DEV_MODEL" ] && [ -z "$CPU_MODEL" ] && warn "No device tree model found in $DT"

# Codec list and hwaccel of the SoC
if [ -n "$SOC_COMPAT" ]; then SOC_KEY=${SOC_COMPAT#*,}; else SOC_KEY=$CPU_MODEL; fi
[ -n "$SOC_OVERRIDE" ] && SOC_KEY=$SOC_OVERRIDE

# "<hwaccel>:<codecs>" of the first SOC_CODECS line matching $1
soc_entry() {
	printf '%s\n' "$SOC_CODECS" | sed 's/#.*//' | while IFS= read -r _l; do
		case $_l in *:*:*) ;; *) continue ;; esac
		_k=$(printf '%s' "${_l%%:*}" | sed 's/^[[:space:]]*//; s/[[:space:]]*$//')
		_v=$(printf '%s' "${_l#*:}" | tr -d ' \t')
		case $1 in
		$_k) printf '%s\n' "$_v"; break ;;
		esac
	done
}

SOC_HWACCEL="" SOC_LIST="" SOC_MAP=""
if [ "$ALL_CODECS" = 1 ]; then
	info "SoC codec list ignored (-A)"
elif [ -z "$SOC_KEY" ]; then
	warn "SoC unknown, testing all codecs"
else
	_e=$(soc_entry "$SOC_KEY")
	if [ -z "$_e" ]; then
		warn "No entry for SoC '$SOC_KEY' in SOC_CODECS, testing all codecs"
	else
		SOC_HWACCEL=${_e%%:*}
		for sc in $(printf '%s' "${_e#*:}" | tr ',' ' '); do
			sn=${sc%%@*}
			is_codec "$sn" || die "Bad codec '$sc' for SoC '$SOC_KEY' in SOC_CODECS"
			SOC_LIST="$SOC_LIST${SOC_LIST:+,}$sn"
			case $sc in *@*) SOC_MAP="$SOC_MAP $sn=${sc#*@}" ;; esac
		done
		info "SoC '$SOC_KEY': hwaccel $SOC_HWACCEL, codecs ${_e#*:}"
	fi
fi

# hwaccel of a -c style codec name
hw_for_codec() {
	if [ -n "$HWACCEL" ]; then echo "$HWACCEL"; return; fi
	for _m in $SOC_MAP; do
		[ "${_m%%=*}" = "$1" ] && { echo "${_m#*=}"; return; }
	done
	echo "${SOC_HWACCEL:-$DEFAULT_HWACCEL}"
}

# Codecs to test: the -c filter limited to the SoC list
TEST_CODECS=""
if [ -n "$CODEC_FILTER" ]; then
	for c in $(printf '%s' "$CODEC_FILTER" | tr ',' ' '); do
		case ",$SOC_LIST," in
		,,|*",$c,"*) TEST_CODECS="$TEST_CODECS${TEST_CODECS:+,}$c" ;;
		*) warn "Codec $c is not supported by SoC '$SOC_KEY', skipped" ;;
		esac
	done
	[ -n "$TEST_CODECS" ] || die "None of the codecs '$CODEC_FILTER' is supported by SoC '$SOC_KEY'"
else
	TEST_CODECS=$SOC_LIST
fi

# Wanted ffprobe codec names (empty: all) and their hwaccel
WANTED_CODECS="" HW_MAP="" HW_USED=""
for c in $(printf '%s' "$TEST_CODECS" | tr ',' ' '); do
	_hw=$(hw_for_codec "$c")
	case " $HW_USED " in *" $_hw "*) ;; *) HW_USED="$HW_USED $_hw" ;; esac
	for _n in $(codec_names "$c"); do
		WANTED_CODECS="$WANTED_CODECS $_n"
		HW_MAP="$HW_MAP $_n=$_hw"
	done
done
[ -n "$HW_USED" ] || HW_USED=" $(hw_for_codec "")"
HW_USED=${HW_USED# }

# hwaccel of an ffprobe codec name
hw_for() {
	for _m in $HW_MAP; do
		[ "${_m%%=*}" = "$1" ] && { echo "${_m#*=}"; return; }
	done
	hw_for_codec ""
}

# ffmpeg input options of the HW decode of ffprobe codec $1 with hwaccel $2
hw_input_opts() {
	if [ "$2" = v4l2m2m ]; then
		case $1 in
		mpeg2video) echo "-c:v mpeg2_v4l2m2m" ;;
		mpeg1video) echo "-c:v mpeg1_v4l2m2m" ;;
		*)          echo "-c:v ${1}_v4l2m2m" ;;
		esac
	else
		echo "-hwaccel $2 $HWACCEL_OPTS"
	fi
}

# Binaries
FFPROBE_BIN=""
for p in $FFPROBE_CANDIDATES; do
	command -v "$p" > /dev/null && { FFPROBE_BIN=$p; break; }
done
[ -n "$FFPROBE_BIN" ] || die "No ffprobe found (tried: $FFPROBE_CANDIDATES)"
if [ "$LIST_ONLY" != 1 ]; then
	command -v "$SW_FFMPEG" > /dev/null || die "SW decoder binary not found: $SW_FFMPEG"
	command -v "$HW_FFMPEG" > /dev/null || die "HW decoder binary not found: $HW_FFMPEG"

	SW_VER=$("$SW_FFMPEG" -hide_banner -version 2>/dev/null | head -n 1 | sed 's/ Copyright.*//')
	HW_VER=$("$HW_FFMPEG" -hide_banner -version 2>/dev/null | head -n 1 | sed 's/ Copyright.*//')

	for _hw in $HW_USED; do
		[ "$_hw" = v4l2m2m ] && continue
		if ! "$HW_FFMPEG" -hide_banner -hwaccels 2>/dev/null | grep -qx "$_hw"; then
			warn "$HW_FFMPEG does not list hwaccel '$_hw' ($("$HW_FFMPEG" -hide_banner -hwaccels 2>/dev/null | tail -n +2 | paste -sd ' ' -))"
		fi
	done
fi

# Frame sync option: -fps_mode on newer ffmpeg, -vsync on older ones
sync_opt() {
	if "$1" -hide_banner -h full 2>/dev/null | grep -q -- '-fps_mode'; then
		echo "-fps_mode passthrough"
	else
		echo "-vsync passthrough"
	fi
}

FRAME_OPTS=""
[ "$MAX_FRAMES" -gt 0 ] && FRAME_OPTS="-frames:v $MAX_FRAMES"

# Settings of this run
setting() {
	printf '%s%-15s:%s %s\n' "$C_HEAD" "$1" "$C_OFF" "$2"
	[ -n "$LOG_FILE" ] && printf '%s [INFO] setting %s: %s\n' "$(ts)" "$1" "$2" >> "$LOG_FILE"
}
if [ "$MAX_FRAMES" -gt 0 ]; then s_frames="first $MAX_FRAMES"; else s_frames=all; fi
if [ "$DECODE_TIMEOUT" -gt 0 ]; then s_timeout="$DECODE_TIMEOUT s"; else s_timeout=none; fi
s_watchdog="hang after $HANG_TIMEOUT s without progress, checked every $WATCHDOG_INTERVAL s"
if [ "$SPEED_RUN" = 1 ]; then
	s_speed="separate decode-only run (hwaccel output format kept in device memory)"
else
	s_speed="MD5 run"
fi

setting "Samples dir" "$SAMPLES_DIR"
setting "File patterns" "$(echo $FILE_PATTERNS)"
if [ "$ALL_CODECS" = 1 ]; then
	s_soc="ignored (-A)"
elif [ -n "$SOC_HWACCEL" ]; then
	s_soc="$SOC_HWACCEL: $SOC_LIST$( [ -n "$SOC_MAP" ] && echo " ($(echo $SOC_MAP | tr '=' '@'))")"
else
	s_soc="none (all codecs)"
fi
# hwaccel per tested codec
s_hw=""
for c in $(printf '%s' "$TEST_CODECS" | tr ',' ' '); do
	s_hw="$s_hw${s_hw:+, }$c: $(hw_for_codec "$c")"
done
[ -n "$s_hw" ] || s_hw="$(hw_for_codec "") (all codecs)"
[ -n "$HWACCEL" ] && s_hw="$s_hw (-a)"
setting "SoC" "${SOC_KEY:-unknown}$( [ -n "$SOC_OVERRIDE" ] && echo ' (-s)')"
setting "SoC codecs" "$s_soc"
setting "Codec filter" "${CODEC_FILTER:-none}"
setting "Tested codecs" "${TEST_CODECS:-all}"
setting "hwaccel" "$s_hw"
setting "ffprobe" "$(command -v "$FFPROBE_BIN")"
if [ "$LIST_ONLY" != 1 ]; then
	setting "SW decoder" "$(command -v "$SW_FFMPEG") ($SW_VER)"
	setting "HW decoder" "$(command -v "$HW_FFMPEG") ($HW_VER)"
	[ -n "$HWACCEL_OPTS" ] && setting "hwaccel opts" "$HWACCEL_OPTS"
	setting "Frames" "$s_frames"
	setting "Timeout" "$s_timeout"
	setting "Watchdog" "$s_watchdog"
	setting "Speed" "$s_speed"
	setting "Keep framemd5" "$( [ "$KEEP_FRAMEMD5" = 1 ] && echo yes || echo no)"
	setting "Output dir" "$OUT_DIR"
	setting "Log" "$LOG_FILE"
	setting "Report" "$MD_FILE"
	setting "ASCII report" "$TXT_FILE"
fi
echo

# ---------------------------------------------------------------------------
# Sample list
# ---------------------------------------------------------------------------

find_samples() {
	set --
	for _p in $FILE_PATTERNS; do
		[ $# -gt 0 ] && set -- "$@" -o
		set -- "$@" -iname "$_p"
	done
	find "$SAMPLES_DIR" -type f \( "$@" \) | sort
}

info "Searching $SAMPLES_DIR for: $(echo $FILE_PATTERNS)"
[ -n "$WANTED_CODECS" ] && info "Testing codecs: $TEST_CODECS ($(echo $WANTED_CODECS))"

# First value of a key in the ffprobe output (MPEG-TS lists streams twice)
pget() { printf '%s\n' "$probe" | sed -n "s/^$1=//p" | head -n 1; }

n_filtered=0
find_samples > "$WORK_DIR/files.txt"
while IFS= read -r f; do
	probe=$("$FFPROBE_BIN" -v error -select_streams v:0 \
		-show_entries stream=codec_name,profile,width,height,pix_fmt \
		-of default=noprint_wrappers=1 "$f" < /dev/null 2>>"${LOG_FILE:-/dev/null}")
	codec=$(pget codec_name)
	if [ -z "$codec" ]; then
		warn "Skipping $f: no video stream found"
		continue
	fi
	if [ -n "$WANTED_CODECS" ]; then
		case " $WANTED_CODECS " in
		*" $codec "*) ;;
		*) debug "Filtered out $f ($codec)"; n_filtered=$((n_filtered + 1)); continue ;;
		esac
	fi
	printf '%s\037%s\037%s\037%s\037%s\n' "$f" "$codec" "$(pget profile)" \
		"$(pget width)x$(pget height)" "$(pget pix_fmt)" >> "$SAMPLES_LIST"
done < "$WORK_DIR/files.txt"

N=$(wc -l < "$SAMPLES_LIST" | tr -d ' ')
info "Found $N sample(s), $n_filtered skipped by codec"
[ "$N" -gt 0 ] || die "No samples to test in $SAMPLES_DIR"

if [ "$LIST_ONLY" = 1 ]; then
	while IFS="$SEP" read -r f codec profile res pixfmt; do
		printf '%-12s %-11s %-14s %s\n' "$codec" "$res" "$pixfmt" "$(relname "$f")"
	done < "$SAMPLES_LIST"
	exit 0
fi

SW_SYNC=$(sync_opt "$SW_FFMPEG")
HW_SYNC=$(sync_opt "$HW_FFMPEG")

# ---------------------------------------------------------------------------
# Decoding
# ---------------------------------------------------------------------------

# Pixel format both decodes are converted to before hashing: the software
# decoder's native one (NV12/P010 from the hwaccel convert to it losslessly).
cmp_pixfmt() {
	case $1 in
	""|nv12|nv21) echo yuv420p ;;
	p010*)        echo yuv420p10le ;;
	*)            echo "$1" ;;
	esac
}

# Hashes of a framemd5 file, one per line
md5_list() { grep -v '^#' "$1" | awk -F, '{ gsub(/ /, "", $NF); print $NF }'; }

# Messages of an ffmpeg that fell back from the hwaccel to software decoding
HW_FALLBACK_RE='hwaccel initialisation returned error|Failed setup for format|No device available for decoder|Failed to get pixel format|hardware accelerated decoding not supported|Hardware is lacking required capabilities'

n_ok=0 n_diff=0 n_fail=0 n_hang=0 i=0

# Handle a decode that did not end by itself; sets status and note
dec_stopped() {
	if [ "$DEC_RESULT" = hang ]; then
		status="decoder hang"
		note="$1 decode hang: no progress for $HANG_TIMEOUT s"
	else
		status=failed
		note="$1 decode timeout after $DECODE_TIMEOUT s"
	fi
	[ -n "$STUCK_PIDS" ] && note="$note, decoder process not killable"
	error "$name: $note, see $2"
	log_tail "$2"
}

exec 3< "$SAMPLES_LIST"
while IFS="$SEP" read -r f codec profile res src_pixfmt <&3; do
	i=$((i + 1))
	name=$(relname "$f")
	tag=$(printf '%03d' "$i")
	base="$OUT_DIR/logs/$tag-$(printf '%s' "${f##*/}" | tr -c 'A-Za-z0-9._-' '_')"
	pixfmt=$(cmp_pixfmt "$src_pixfmt")
	status="" fps="-" rel="-" note="" frames="" hw_time=0 hw_fps=""
	hw=$(hw_for "$codec")
	hw_in=$(hw_input_opts "$codec" "$hw")
	hw_out=$(hw_output_format "$hw")

	info "[$i/$N] $name ($codec $profile $res $src_pixfmt), $hw"
	[ -n "$STUCK_PIDS" ] && warn "Decoder process(es)$STUCK_PIDS still stuck in the driver"

	# Software reference
	run_decode "$base.sw.log" "$base.sw.progress" "$SW_FFMPEG" \
		-hide_banner -nostdin -loglevel info \
		-i "$f" -map 0:v:0 -an -sn -dn $SW_SYNC $FRAME_OPTS \
		-pix_fmt "$pixfmt" -f framemd5 "$base.sw.framemd5"
	rc=$DEC_RC
	debug "SW decode $DEC_RESULT rc=$rc in $DEC_TIME s"
	if [ "$DEC_RESULT" != ok ]; then
		dec_stopped SW "$base.sw.log"
		# The reference decoder hanging is not the HW decoder's fault
		status=failed
	elif [ $rc -ne 0 ] || [ ! -s "$base.sw.framemd5" ]; then
		status=failed
		note="SW decode failed (rc=$rc)"
		error "$name: $note, see $base.sw.log"
		log_tail "$base.sw.log"
	fi

	# Hardware decode with MD5
	if [ -z "$status" ]; then
		run_decode "$base.hw.log" "$base.hw.progress" "$HW_FFMPEG" \
			-hide_banner -nostdin -loglevel info \
			$hw_in \
			-i "$f" -map 0:v:0 -an -sn -dn $HW_SYNC $FRAME_OPTS \
			-pix_fmt "$pixfmt" -f framemd5 "$base.hw.framemd5"
		rc=$DEC_RC
		hw_time=$DEC_TIME
		hw_fps=$DEC_FPS
		debug "HW decode $DEC_RESULT rc=$rc in $hw_time s"
		if [ "$DEC_RESULT" != ok ]; then
			dec_stopped HW "$base.hw.log"
		elif [ $rc -ne 0 ] || [ ! -s "$base.hw.framemd5" ]; then
			status=failed
			note="HW decode failed (rc=$rc)"
			error "$name: $note, see $base.hw.log"
			log_tail "$base.hw.log"
		elif grep -Eqi "$HW_FALLBACK_RE" "$base.hw.log"; then
			status=failed
			note="hwaccel not used (software fallback)"
			error "$name: $note, see $base.hw.log"
			log_tail "$base.hw.log"
		fi
	fi

	# Compare
	if [ -z "$status" ]; then
		md5_list "$base.sw.framemd5" > "$base.sw.md5"
		md5_list "$base.hw.framemd5" > "$base.hw.md5"
		sw_n=$(wc -l < "$base.sw.md5" | tr -d ' ')
		hw_n=$(wc -l < "$base.hw.md5" | tr -d ' ')
		frames=$hw_n
		if cmp -s "$base.sw.md5" "$base.hw.md5"; then
			status="bit exact"
			info "$name: bit exact ($hw_n frames)"
		else
			status="not bit exact"
			first=$(paste -d ' ' "$base.sw.md5" "$base.hw.md5" |
				awk '$1 != $2 { print NR - 1; exit }')
			bad=$(paste -d ' ' "$base.sw.md5" "$base.hw.md5" |
				awk '$1 != $2 { n++ } END { print n + 0 }')
			note="$bad/$sw_n frames differ, first at frame ${first:-?}"
			[ "$sw_n" -ne "$hw_n" ] && note="$note, frame count SW $sw_n HW $hw_n"
			warn "$name: not bit exact: $note"
		fi

		# Speed: separate decode-only run, or the MD5 run
		spx=""
		if [ "$SPEED_RUN" = 1 ]; then
			run_decode "$base.speed.log" "$base.speed.progress" "$HW_FFMPEG" \
				-hide_banner -nostdin -loglevel info \
				$hw_in ${hw_out:+-hwaccel_output_format $hw_out} \
				-i "$f" -map 0:v:0 -an -sn -dn $HW_SYNC $FRAME_OPTS \
				-f null -
			rc=$DEC_RC
			if [ "$DEC_RESULT" != ok ]; then
				_res=$status
				dec_stopped "HW speed run" "$base.speed.log"
				note="$note (MD5 run: $_res)"
				spx=$(ff_stat "$base.hw.log" speed)
			elif [ $rc -eq 0 ]; then
				hw_time=$DEC_TIME
				hw_fps=$DEC_FPS
				sp_frames=$(ff_stat "$base.speed.log" frame)
				[ -n "$sp_frames" ] && frames=$sp_frames
				spx=$(ff_stat "$base.speed.log" speed)
			else
				warn "$name: speed run failed (rc=$rc), using the MD5 run"
				log_tail "$base.speed.log"
				spx=$(ff_stat "$base.hw.log" speed)
			fi
		else
			spx=$(ff_stat "$base.hw.log" speed)
		fi
		# fps measured by ffmpeg; wall time (includes start-up) if missing
		case $hw_fps in
		""|0|0.0|0.00)
			fps=$(awk -v n="$frames" -v t="$hw_time" \
				'BEGIN { if (t > 0) printf "%.1f", n / t; else print "?" }') ;;
		*)
			fps=$(awk -v f="$hw_fps" 'BEGIN { printf "%.1f", f }') ;;
		esac
		[ -n "$spx" ] && rel="${spx}x"
		info "$name: HW speed $fps fps, $rel"
	fi

	case $status in
	"bit exact")     n_ok=$((n_ok + 1)) ;;
	"not bit exact") n_diff=$((n_diff + 1)) ;;
	"decoder hang")  n_hang=$((n_hang + 1)) ;;
	*)               n_fail=$((n_fail + 1)) ;;
	esac
	info_str=$codec
	[ -n "$profile" ] && info_str="$info_str $profile"
	info_str="$info_str $res $src_pixfmt"
	printf '%s\037%s\037%s\037%s\037%s\037%s\037%s\n' "$f" "$info_str" "$status" \
		"$fps" "$rel" "$hw" "$note" >> "$RESULTS_LIST"

	if [ "$KEEP_FRAMEMD5" != 1 ]; then
		rm -f "$base.sw.framemd5" "$base.hw.framemd5" "$base.sw.md5" "$base.hw.md5"
	fi
done
exec 3<&-

# ---------------------------------------------------------------------------
# Results
# ---------------------------------------------------------------------------

w_file=4 w_prof=7 w_res=13 w_fps=3 w_rel=14
while IFS="$SEP" read -r f prof status fps rel hw note; do
	l=$(relname "$f")
	[ ${#l} -gt $w_file ] && w_file=${#l}
	[ ${#prof} -gt $w_prof ] && w_prof=${#prof}
	[ ${#fps} -gt $w_fps ] && w_fps=${#fps}
done < "$RESULTS_LIST"
[ $w_file -gt 60 ] && w_file=60
[ $w_prof -gt 50 ] && w_prof=50

echo
printf "%s%-${w_file}s  %-${w_prof}s  %-${w_res}s  %${w_fps}s  %${w_rel}s%s\n" "$C_HEAD" \
	file profile result fps "relative speed" "$C_OFF"
awk -v n=$((w_file + w_prof + w_res + w_fps + w_rel + 8)) \
	'BEGIN { while (n-- > 0) printf "-"; print "" }'
while IFS="$SEP" read -r f prof status fps rel hw note; do
	case $status in
	"bit exact")     col=$C_OK ;;
	"not bit exact") col=$C_DIFF ;;
	*)               col=$C_FAIL ;;
	esac
	printf "%-${w_file}s  %-${w_prof}s  %s%-${w_res}s%s  %${w_fps}s  %${w_rel}s\n" \
		"$(short "$(relname "$f")" "$w_file")" "$(short "$prof" "$w_prof")" \
		"$col" "$status" "$C_OFF" "$fps" "$rel"
done < "$RESULTS_LIST"
echo
printf 'Total %s: %s%s bit exact%s, %s%s not bit exact%s, %s%s failed%s, %s%s decoder hang%s\n' "$N" \
	"$C_OK" "$n_ok" "$C_OFF" "$C_DIFF" "$n_diff" "$C_OFF" "$C_FAIL" "$n_fail" "$C_OFF" \
	"$C_FAIL" "$n_hang" "$C_OFF"
echo

md_cell() {
	_s=$(printf '%s' "$1" | sed 's/|/\\|/g')
	printf '%s' "${_s:--}"
}

if [ "$MAX_FRAMES" -gt 0 ]; then md_frames="first $MAX_FRAMES"; else md_frames=all; fi
if [ "$SPEED_RUN" = 1 ]; then
	md_speed="decode only, frames kept in device memory"
else
	md_speed="MD5 run (includes download and hashing)"
fi
md_samples="\`$SAMPLES_DIR\`, codecs: ${TEST_CODECS:-all}"

{
	echo "# Video decoder test results"
	echo
	echo "Generated by $SCRIPT_NAME v$SCRIPT_VERSION ($SCRIPT_AUTHOR)"
	echo
	echo "| | |"
	echo "|---|---|"
	echo "| Date | $(ts) |"
	echo "| SoC family | $(md_cell "$SOC_DESC") |"
	echo "| Device | $(md_cell "$DEV_MODEL") |"
	echo "| Kernel | $(md_cell "$KERNEL") |"
	echo "| SoC codecs | $(md_cell "${SOC_KEY:-unknown}: $s_soc") |"
	echo "| SW decoder | \`$SW_FFMPEG\` ($(md_cell "$SW_VER")) |"
	echo "| HW decoder | \`$HW_FFMPEG\` ($(md_cell "$HW_VER")) |"
	echo "| hwaccel | $(md_cell "$s_hw") |"
	echo "| Samples | $md_samples |"
	echo "| Frames | $md_frames |"
	echo "| Speed | $md_speed |"
	echo "| Watchdog | $s_watchdog |"
	echo
	echo "**$N tested: $n_ok bit exact, $n_diff not bit exact, $n_fail failed, $n_hang decoder hang**"
	echo
	echo "| File | Profile | hwaccel | Result | fps | Relative speed | Notes |"
	echo "|---|---|---|---|--:|--:|---|"
	while IFS="$SEP" read -r f prof status fps rel hw note; do
		case $status in
		"bit exact")     md_res="🟢 bit exact" ;;
		"not bit exact") md_res="⚫ not bit exact" ;;
		"decoder hang")  md_res="🔴 decoder hang" ;;
		*)               md_res="🔴 failed" ;;
		esac
		echo "| $(md_cell "$(relname "$f")") | $(md_cell "$prof") | $hw | $md_res | $(md_cell "$fps") | $(md_cell "$rel") | $(md_cell "$note") |"
	done < "$RESULTS_LIST"
} > "$MD_FILE"

# Same report as plain ASCII text with a bordered table
{
	echo "Video decoder test results"
	echo "Generated by $SCRIPT_NAME v$SCRIPT_VERSION ($SCRIPT_AUTHOR)"
	echo
	printf '%-12s: %s\n' \
		"Date" "$(ts)" \
		"SoC family" "$SOC_DESC" \
		"Device" "${DEV_MODEL:-unknown}" \
		"Kernel" "$KERNEL" \
		"SoC codecs" "${SOC_KEY:-unknown}: $s_soc" \
		"SW decoder" "$SW_FFMPEG ($SW_VER)" \
		"HW decoder" "$HW_FFMPEG ($HW_VER)" \
		"hwaccel" "$s_hw" \
		"Samples" "$SAMPLES_DIR, codecs: ${TEST_CODECS:-all}" \
		"Frames" "$md_frames" \
		"Speed" "$md_speed" \
		"Watchdog" "$s_watchdog"
	echo
	echo "$N tested: $n_ok bit exact, $n_diff not bit exact, $n_fail failed, $n_hang decoder hang"
	echo
	awk -F "$SEP" -v pre="$SAMPLES_DIR/" '
		function cell(v) { return v == "" ? "-" : v }
		function line(   i, s) {
			s = "+"
			for (i = 1; i <= nc; i++) s = s sprintf("%s+", dash(w[i] + 2))
			print s
		}
		function dash(n,   s) { s = ""; while (n-- > 0) s = s "-"; return s }
		function row(r,   i, s, v) {
			s = "|"
			for (i = 1; i <= nc; i++) {
				v = c[r, i]
				if (right[i]) s = s sprintf(" %" w[i] "s |", v)
				else          s = s sprintf(" %-" w[i] "s |", v)
			}
			print s
		}
		BEGIN {
			nc = split("File|Profile|hwaccel|Result|fps|Relative speed|Notes", h, "|")
			for (i = 1; i <= nc; i++) { c[0, i] = h[i]; w[i] = length(h[i]) }
			right[5] = right[6] = 1
		}
		{
			# f prof status fps rel hw note
			n++
			f = $1
			if (index(f, pre) == 1) f = substr(f, length(pre) + 1)
			c[n, 1] = f; c[n, 2] = cell($2); c[n, 3] = cell($6)
			c[n, 4] = cell($3); c[n, 5] = cell($4); c[n, 6] = cell($5)
			c[n, 7] = cell($7)
			for (i = 1; i <= nc; i++) if (length(c[n, i]) > w[i]) w[i] = length(c[n, i])
		}
		END {
			line(); row(0); line()
			for (r = 1; r <= n; r++) row(r)
			line()
		}' "$RESULTS_LIST"
} > "$TXT_FILE"

info "Done: $n_ok bit exact, $n_diff not bit exact, $n_fail failed, $n_hang decoder hang"
[ -n "$STUCK_PIDS" ] && warn "Decoder process(es)$STUCK_PIDS are still stuck in the driver"
info "Report: $MD_FILE"
info "ASCII report: $TXT_FILE"
info "Log: $LOG_FILE"
echo "Report: $MD_FILE"
echo "        $TXT_FILE"
echo "Log:    $LOG_FILE"

[ $n_fail -eq 0 ] && [ $n_diff -eq 0 ] && [ $n_hang -eq 0 ]
