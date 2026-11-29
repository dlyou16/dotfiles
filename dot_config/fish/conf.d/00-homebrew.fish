# Put Homebrew on PATH (macOS / Linuxbrew); no-op where brew isn't installed
for prefix in /opt/homebrew /usr/local /home/linuxbrew/.linuxbrew
    if test -x $prefix/bin/brew
        # shellenv fails for accounts that share another user's Homebrew install
        $prefix/bin/brew shellenv fish 2>/dev/null | source
        fish_add_path -g $prefix/bin $prefix/sbin
        break
    end
end
