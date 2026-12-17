#!/usr/bin/env nix
#! nix shell ..#nixosConfigurations.framework.pkgs.tpm2-tools --command bash
# shellcheck shell=bash
set -euo pipefail

device=/dev/disk/by-uuid/9a0114c3-68cf-4d00-a5dd-ccb84498ff5c
tcti=device:/dev/tpmrm0
max_tries=5
recovery_seconds=60

# Check the host, fallback password and TPM access before making any changes.
validate_prerequisites() {
    if [[ $(hostname) != framework ]]; then
        echo "Run this script on framework only." >&2
        return 1
    fi

    # Require a terminal so --auth=file:- cannot read the lockout password from a pipe or file.
    if [[ ${1:-} == --ask-lockout-auth && ! -t 0 ]]; then
        echo "TPM lockout authorization requires an interactive terminal." >&2
        return 1
    fi

    slots=$(sudo systemd-cryptenroll --no-pager "$device")
    if ! grep -qw password <<<"$slots"; then
        echo "No fallback LUKS password slot found. Aborting." >&2
        return 1
    fi

    properties=$(sudo tpm2_getcap -T "$tcti" properties-variable)
}

# Enroll a PIN-protected key without PCR binding only if no TPM2 slot exists.
enroll_tpm2_pin() {
    if grep -qw tpm2 <<<"$slots"; then
        echo "Keeping the existing TPM2 slot."
        return 0
    fi

    sudo systemd-cryptenroll \
        --tpm2-device=auto \
        --tpm2-pcrs="" \
        --tpm2-with-pin=yes \
        "$device"
}

# Limit failed attempts across the TPM only when authorization is available.
configure_tpm2_lockout() {
    local -a auth=()

    if [[ ${1:-} == --ask-lockout-auth ]]; then
        echo "Enter the TPM lockout authorization when prompted. Do not guess it." >&2
        auth=(--auth=file:-)
    elif ! grep -Eq '^[[:space:]]*lockoutAuthSet:[[:space:]]+0[[:space:]]*$' <<<"$properties"; then
        echo "Keeping the current TPM lockout policy because lockoutAuthSet is not confirmed as 0." >&2
        echo "Use --ask-lockout-auth only if you know the TPM lockout authorization." >&2
        return 0
    fi

    echo "TPM-wide policy: $max_tries failed attempts, one attempt restored every $recovery_seconds seconds."
    sudo tpm2_dictionarylockout -T "$tcti" \
        "${auth[@]}" \
        --setup-parameters \
        --max-tries="$max_tries" \
        --recovery-time="$recovery_seconds"
}

# Show the current LUKS slots, TPM lockout settings, and failed attempt count.
report_status() {
    sudo systemd-cryptenroll --no-pager "$device"
    sudo tpm2_getcap -T "$tcti" properties-variable |
        grep -E '^TPM2_PT_(MAX_AUTH_FAIL|LOCKOUT_INTERVAL|LOCKOUT_COUNTER):'
}

if (($# > 1)) || [[ $# == 1 && $1 != --ask-lockout-auth ]]; then
    echo "Usage: $0 [--ask-lockout-auth]" >&2
    exit 2
fi

validate_prerequisites "$@"
enroll_tpm2_pin
configure_tpm2_lockout "$@"
report_status
