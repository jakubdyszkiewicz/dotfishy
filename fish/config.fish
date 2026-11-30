set -gx PATH $HOME/bin $PATH
set -gx KUMA_REPORTS_ENABLED false
set -gx GOPATH $HOME/go
set -gx PATH $GOPATH/bin $PATH
set -gx CLOUDSDK_PYTHON python2
alias c="bat"
alias python="python3"

set -gx __kube_ps_enabled 1

set fish_greeting # disable intro message

# machine specific config
set -l profile_file ~/.dotfishy/profile
if test -f $profile_file
    set -l profile (string trim -- (cat $profile_file))
    switch $profile
        case work
            source ~/.config/fish/profiles/work.fish
        case priv
            source ~/.config/fish/profiles/priv.fish
    end
end

# Rancher Desktop (Mac only). Set its "PATH Management" to Manual, so it does not
# write its own block here with a fixed /Users/<name> path.
if test (uname) = Darwin
    fish_add_path --prepend $HOME/.rd/bin
end
