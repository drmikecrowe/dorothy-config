# AWS SSO CLI for Fish
# aws-sso-cli prints bash `export`/`unset` lines, so translate them to fish.

function __aws_sso_args
    if set -q AWS_SSO_HELPER_ARGS
        string split ' ' -- $AWS_SSO_HELPER_ARGS
    else
        echo -L
        echo error
        echo --no-config-check
    end
end

function __aws_sso_apply
    aws-sso-cli (__aws_sso_args) eval $argv \
        | string replace -r '^export\s+(\w+)=(.*)$' 'set -gx $1 $2' \
        | string replace -r '^unset\s+(\w+)$' 'set -e $1' \
        | source
end

function aws-sso-profile
    if test -n "$AWS_PROFILE"
        echo "Unable to assume a role while AWS_PROFILE is set"
        return 1
    end
    if test (count $argv) -eq 0
        echo "Usage: aws-sso-profile <profile>"
        return 1
    end
    __aws_sso_apply -p $argv[1]
    test "$AWS_SSO_PROFILE" = "$argv[1]"
end

function aws-sso-clear
    if test -z "$AWS_SSO_PROFILE"
        echo "AWS_SSO_PROFILE is not set"
        return 1
    end
    __aws_sso_apply -c
end

complete -c aws-sso-profile -f -a '(aws-sso-cli (__aws_sso_args) list --csv Profile 2>/dev/null)'
