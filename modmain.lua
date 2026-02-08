-- 自定义着色器 - 客户端模组
-- 使用游戏的 Colour Cube 系统实现画面滤镜效果

GLOBAL.setmetatable(env, { __index = function(t, k) return GLOBAL.rawget(GLOBAL, k) end })

if TheNet and TheNet:IsDedicated() then
    return
end

local COLOUR_CUBES = {
    -- 基础风格
    ghost        = "images/colour_cubes/ghost_cc.tex",
    sepia        = "images/colour_cubes/sepia_cc.tex",
    
    -- 发疯系列
    insane_day   = "images/colour_cubes/insane_day_cc.tex",
    insane_dusk  = "images/colour_cubes/insane_dusk_cc.tex",
    insane_night = "images/colour_cubes/insane_night_cc.tex",
    
    -- 时间系列
    dawn         = "images/colour_cubes/dawn_cc.tex",
    dusk         = "images/colour_cubes/dusk_cc.tex",
    full_moon    = "images/colour_cubes/full_moon_cc.tex",
    new_moon     = "images/colour_cubes/new_moon_cc.tex",
    
    -- 季节系列
    autumn       = "images/colour_cubes/autumn_cc.tex",
    winter       = "images/colour_cubes/winter_cc.tex",
    spring       = "images/colour_cubes/spring_cc.tex",
    summer       = "images/colour_cubes/summer_cc.tex",
    
    -- 洞穴/地下系列
    cave         = "images/colour_cubes/caves_default.tex",
    cave_dusk    = "images/colour_cubes/caves_dusk_cc.tex",
    cave_night   = "images/colour_cubes/caves_night_cc.tex",
    ruins        = "images/colour_cubes/ruins_default_cc.tex",
    
    -- 特殊事件
    purple_moon  = "images/colour_cubes/purple_moon_cc.tex",
    forge        = "images/colour_cubes/forge_cc.tex",
    gorge        = "images/colour_cubes/gorge_cc.tex",
    halloween    = "images/colour_cubes/halloween_cc.tex",
    winters_feast= "images/colour_cubes/winters_feast_cc.tex",
    mole         = "images/colour_cubes/mole_cc.tex",
    
    -- 颜色滤镜
    red_filter   = "images/colour_cubes/red_moon_cc.tex",
    blue_filter  = "images/colour_cubes/blue_moon_cc.tex",
    green_filter = "images/colour_cubes/green_moon_cc.tex",
    yellow_filter= "images/colour_cubes/yellow_moon_cc.tex",
    purple_filter= "images/colour_cubes/purple_moon_cc.tex",
    
    -- 夜视/增强
    night_vision = "images/colour_cubes/night_vision_cc.tex",
    high_contrast= "images/colour_cubes/beaver_vision_cc.tex",
    vivid        = "images/colour_cubes/summer_cc.tex",
    soft         = "images/colour_cubes/spring_cc.tex",
    
    -- 其他特效
    dream        = "images/colour_cubes/lunacy_regular_cc.tex",
    shadow       = "images/colour_cubes/shadow_cc.tex",
    moon_island  = "images/colour_cubes/moon_island_cc.tex",
    moon_stone   = "images/colour_cubes/moonrock_cc.tex",
}

local function GetShaderPath()
    local preset = (GetModConfigData and GetModConfigData("shader_preset")) or "none"
    if preset == "none" then
        return nil
    end
    return COLOUR_CUBES[preset]
end

local function ApplyShader()
    if not TheWorld or not TheWorld:IsValid() then
        return
    end
    if not TheWorld.components or not TheWorld.components.colourcube then
        return
    end

    local path = GetShaderPath()
    TheWorld:PushEvent("overridecolourcube", path)
end

-- 进入游戏后应用着色器
local function OnPlayerActivated(_, player)
    if player ~= ThePlayer then
        return
    end
    if TheWorld and TheWorld:IsValid() then
        TheWorld:DoTaskInTime(0.5, ApplyShader)
    end
end

-- 注册事件
local function Setup()
    if not TheWorld or not TheWorld:IsValid() then
        return
    end

    TheWorld:ListenForEvent("playeractivated", OnPlayerActivated)
    TheWorld:DoTaskInTime(0.5, ApplyShader)
end

-- 游戏加载完成后初始化
AddSimPostInit(Setup)
