#!/bin/bash
# Types the open extra properties in the downloaded OpenAPI document, in place.
#
# Some schemas, such as ProblemDetails, declare "additionalProperties": {},
# which allows any value. oapi-codegen turns that into map[string]interface{}
# and decodes each value into an interface{}. Here every such schema keeps its
# extra properties but gets json.RawMessage as the value type, so the client
# stores the raw JSON and decodes nothing into an untyped value.
set -euo pipefail
trap 'on_error "$?" "$LINENO"' ERR

LOG_FILE="${LOG_FILE:-/tmp/$(basename "$0" .sh).log}"
exec > >(tee -a "$LOG_FILE") 2>&1

SPEC_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)/api"
readonly SPEC_DIR
tmp=""
readonly SPEC="${SPEC_DIR}/openapi.json"

on_error() {
	local exit_code="$1"
	local line="$2"

	printf '{"level":"ERROR","file":"%s","line":%d,"msg":"command failed","exit_code":%d}\n' \
		"${BASH_SOURCE[1]}" "$line" "$exit_code" >&2
}

log() {
	local level="$1"
	shift

	jq -nc \
		--arg time "$(date -u '+%Y-%m-%dT%H:%M:%SZ')" \
		--arg level "$level" \
		--arg file "${BASH_SOURCE[1]##*/}" \
		--arg line "${BASH_LINENO[0]}" \
		--arg func "${FUNCNAME[1]:-main}" \
		--arg msg "$*" \
		'{time:$time,level:$level,file:$file,line:($line|tonumber),func:$func,msg:$msg}' >&2
}

main() {
	if [[ ! -f "$SPEC" ]]; then
		log ERROR "spec missing path=${SPEC}"
		exit 1
	fi

	tmp="$(mktemp "${SPEC_DIR}/.openapi.json.XXXXXX")"
	trap 'rm -f -- "$tmp"' EXIT

	jq '
		.components.schemas |= map_values(
			if (.additionalProperties == {}) then
				.additionalProperties = {"x-go-type": "json.RawMessage"}
			else
				.
			end
		)
	' "$SPEC" >"$tmp"

	chmod 0644 "$tmp"
	mv -- "$tmp" "$SPEC"
	log INFO "typed open properties schemas=$(jq -r '[.components.schemas | to_entries[] | select(.value.additionalProperties | objects | .["x-go-type"] == "json.RawMessage") | .key] | join(",")' "$SPEC")"
}

main "$@"
