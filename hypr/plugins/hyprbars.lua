if hl.plugin.hyprbars ~= nil then
    hl.config({
        plugin = {
            hyprbars = {
                bar_color = "rgba(151b23a5)",
                bar_blur = true,
                -- bar_precedence_over_border = true,
                bar_part_of_window = false,
                on_double_click = "hyprctl dispatch \'hl.dsp.window.fullscreen({mode=\"maximized\",action=\"toggle\"})\'",
                bar_height = 20,
                bar_text_size = 13,
            }
        }
    })

    hl.plugin.hyprbars.add_button({
        fg_color = "rgb(ffffff)",
        bg_color = "rgba(00000000)",
        size = 21,
        icon = "🗙",
        action = "hyprctl dispatch 'hl.dsp.window.close()'"
    })
end
