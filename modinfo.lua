name = "Custom Shader"
description = [[
客户端模组：自定义画面着色器/滤镜效果。
支持黑白风、幽灵风、发疯风等多种预设，按 B 键可开关当前效果。
]]

author = "橙小幸"
version = "1.0"
api_version = 10
dst_compatible = true
all_clients_require_mod = false
client_only_mod = true

configuration_options =
{
    {
        name = "shader_preset",
        label = "着色器预设",
        options =
        {
            { description = "关闭", data = "none" },
            { description = "黑白/幽灵风", data = "ghost" },
            { description = "发疯风格（黄昏）", data = "insane_dusk" },
            { description = "发疯风格（夜晚）", data = "insane_night" },
            { description = "洞穴风格", data = "cave" },
            { description = "紫色月光", data = "purple_moon" },
        },
        default = "none",
    },
    {
        name = "toggle_key",
        label = "开关快捷键",
        options =
        {
            { description = "B 键", data = 66 },
            { description = "N 键", data = 78 },
            { description = "G 键", data = 71 },
        },
        default = 66,
    },
}
