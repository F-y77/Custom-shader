name = "Custom Shader"
description = [[
客户端模组：自定义画面着色器/滤镜效果。

支持 35+ 种预设效果：
• 基础风格：黑白、棕褐色
• 发疯系列：白天、黄昏、夜晚
• 时间系列：黎明、黄昏、满月、新月
• 季节系列：春夏秋冬
• 洞穴系列：洞穴、遗迹
• 特殊事件：熔炉、暴食节、万圣节、冬季盛宴
• 颜色滤镜：红、蓝、绿、黄、紫
• 增强模式：夜视、高对比度、鲜艳、柔和
• 其他特效：梦境、暗影、月岛、月石

在模组配置中选择预设，进入游戏后自动加载效果。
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
            -- 基础风格
            { description = "黑白/幽灵风", data = "ghost" },
            { description = "棕褐色/怀旧风", data = "sepia" },
            
            -- 发疯系列
            { description = "发疯风格（黄昏）", data = "insane_dusk" },
            { description = "发疯风格（夜晚）", data = "insane_night" },
            { description = "发疯风格（白天）", data = "insane_day" },
            
            -- 时间系列
            { description = "黎明", data = "dawn" },
            { description = "黄昏", data = "dusk" },
            { description = "满月夜晚", data = "full_moon" },
            { description = "新月夜晚", data = "new_moon" },
            
            -- 季节系列
            { description = "秋季", data = "autumn" },
            { description = "冬季", data = "winter" },
            { description = "春季", data = "spring" },
            { description = "夏季", data = "summer" },
            
            -- 洞穴/地下系列
            { description = "洞穴风格", data = "cave" },
            { description = "洞穴（黄昏）", data = "cave_dusk" },
            { description = "洞穴（夜晚）", data = "cave_night" },
            { description = "遗迹风格", data = "ruins" },
            
            -- 特殊事件
            { description = "紫色月光", data = "purple_moon" },
            { description = "熔炉风格", data = "forge" },
            { description = "暴食节风格", data = "gorge" },
            { description = "万圣节", data = "halloween" },
            { description = "冬季盛宴", data = "winters_feast" },
            { description = "鼹鼠风格", data = "mole" },
            
            -- 颜色滤镜
            { description = "红色滤镜", data = "red_filter" },
            { description = "蓝色滤镜", data = "blue_filter" },
            { description = "绿色滤镜", data = "green_filter" },
            { description = "黄色滤镜", data = "yellow_filter" },
            { description = "紫色滤镜", data = "purple_filter" },
            
            -- 夜视/增强
            { description = "夜视模式", data = "night_vision" },
            { description = "高对比度", data = "high_contrast" },
            { description = "鲜艳模式", data = "vivid" },
            { description = "柔和模式", data = "soft" },
            
            -- 其他特效
            { description = "梦境风格", data = "dream" },
            { description = "暗影风格", data = "shadow" },
            { description = "月岛风格", data = "moon_island" },
            { description = "月石风格", data = "moon_stone" },
        },
        default = "none",
    },
}
