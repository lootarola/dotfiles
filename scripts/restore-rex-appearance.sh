#!/bin/sh
set -eu

rex_bin=${REX_BIN:-rex}
config_dir="$(CDPATH= cd -- "$(dirname -- "$0")/../rex/.config/rex" && pwd)"

apply() {
    "$rex_bin" do "$@"
}

apply client.setting.interface.appearance.scheme value=dark
apply client.setting.interface.appearance.tint value=true
apply client.setting.interface.toolbar.layout value=above
apply client.setting.interface.tab_behavior.fill value=false
apply client.setting.interface.tabs.color value=active_tabs
apply client.setting.interface.tabs.shell_icon_theme value=theme
apply client.setting.interface.tabs.count value=1
apply client.setting.interface.panes.density value=compact
apply client.setting.interface.panes.headers value=hidden
apply client.setting.interface.pane_padding.horizontal value=10
apply client.setting.interface.pane_padding.color value=automatic
apply client.setting.interface.pane_padding.program_background value=true
apply client.setting.interface.active_panes.active_border value=true
apply client.setting.interface.active_panes.active_border_color value=blue
apply client.setting.interface.active_panes.active_border_animation value=fade
apply client.setting.interface.active_panes.fade value=both
apply client.setting.interface.active_panes.inactive_window value=true
apply client.setting.interface.app_icon.selection value=default
apply client.setting.themes.light.palette value=merino-light
apply client.setting.terminal.typography.font 'value=JetBrains Mono'
apply client.setting.terminal.typography.size value=13
apply client.setting.terminal.typography.line_height value=0
apply client.setting.terminal.advanced_fonts.character_spacing value=0
apply client.setting.terminal.advanced_fonts.bold_italic value=both
apply client.setting.terminal.advanced_fonts.synthesize value=true
apply client.setting.terminal.advanced_fonts.smoothing value=true
apply client.setting.terminal.colors.contrast value=false
apply client.setting.terminal.colors.palette value=false
apply client.setting.terminal.colors.display_p3 value=true
apply client.setting.terminal.cursor.interval value=250
apply client.setting.terminal.cursor.blink value=fast
apply client.setting.terminal.cursor.style value=block
apply client.setting.terminal.cursor.force value=false
apply client.setting.terminal.cursor.shaders value=true
apply client.setting.terminal.cursor.shader value=warp
apply client.setting.terminal.keyboard.sequence_hints value=true
apply client.setting.terminal.scrolling.smooth value=true
apply client.sidebar.activity.by_priority
apply client.theme.import "path=$config_dir/themes/TokyoNight Storm"
apply client.theme.import "path=$config_dir/themes/TokyoNight"

echo "Restored Rex appearance preferences."
