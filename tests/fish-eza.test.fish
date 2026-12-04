set -g root (path resolve (status dirname)/..)
set -g tmp (mktemp -d)
set -gx TERM xterm
mkdir -p $tmp/bin $tmp/home $tmp/work

# Stand-ins that print how they were called, so no real tools are needed
for tool in eza
    printf '#!/bin/sh\necho "%s $*"\n' $tool >$tmp/bin/$tool
    chmod +x $tmp/bin/$tool
end
set -gx PATH $tmp/bin $PATH

# Run a script in a fresh interactive shell that has loaded the plugin
function run
    env HOME=$tmp/home root=$root tmp=$tmp fish --no-config --interactive -c "
        set -p fish_function_path \$root/functions
        cd \$tmp/work
        source \$root/conf.d/fish-eza.fish
        $argv" 2>&1
end


@test "an update event leaves the plugin loaded" "$(run 'emit fish-eza_update; functions -q ll; and echo yes')" = yes
@test "la uses eza_params" "$(run 'set -g eza_params --mine; la')" = "eza --mine -lbhHigUmuSa"
@test "update and uninstall keep eza_params" "$(run 'set -g eza_params --mine; emit fish-eza_update; emit fish-eza_uninstall; echo $eza_params')" = --mine

@test "uninstall removes what the plugin defined" "$(run 'emit fish-eza_uninstall; for f in ls rls la lx l ll llm lt tree; functions -q $f; and echo $f; end' | string join ' ')" = ""

@test "non-interactive shells keep the real ls" "$(env HOME=$tmp/home fish --no-config -c "source $root/conf.d/fish-eza.fish; functions ls | string match -q '*_fish_eza_*'; or echo untouched")" = untouched

command rm -rf -- $tmp
