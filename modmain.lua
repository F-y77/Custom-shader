-- 自定义着色器 - 客户端模组
-- 使用游戏的 Colour Cube 系统实现画面滤镜效果

GLOBAL.setmetatable(env, { __index = function(t, k) return GLOBAL.rawget(GLOBAL, k) end })

if TheNet and TheNet:IsDedicated() then
    return
end

local COLOUR_CUBES = {
    ghost       = "images/colour_cubes/ghost_cc.tex",        -- 黑白/幽灵风
    insane_dusk = "images/colour_cubes/insane_dusk_cc.tex",  -- 发疯风格（黄昏）
    insane_night= "images/colour_cubes/insane_night_cc.tex", -- 发疯风格（夜晚）
    cave        = "images/colour_cubes/caves_default.tex",   -- 洞穴风格
    purple_moon = "images/colour_cubes/purple_moon_cc.tex",  -- 紫色月光
}

local enabled = true  -- 当前是否应用效果（按快捷键可切换）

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

    local path = enabled and GetShaderPath() or nil
    TheWorld:PushEvent("overridecolourcube", path)
end

local function OnKeyPressed()
    if not TheWorld or not TheWorld:IsValid() then
        return
    end
    if GetShaderPath() == nil then
        return  -- 预设为「关闭」时，快捷键无效
    end

    enabled = not enabled
    ApplyShader()

    if ThePlayer then
        local talker = ThePlayer.components and ThePlayer.components.talker or
            (ThePlayer.replica and ThePlayer.replica.talker)
        if talker and talker.Say then
            local msg = enabled and "着色器: 开启" or "着色器: 关闭"
            talker:Say(msg, 2, true)
        end
    end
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

-- 绑定快捷键并注册事件
local function Setup()
    if not TheWorld or not TheWorld:IsValid() then
        return
    end

    TheWorld:ListenForEvent("playeractivated", OnPlayerActivated)
    TheWorld:DoTaskInTime(0.5, ApplyShader)

    local key = (GetModConfigData and GetModConfigData("toggle_key")) or 66  -- 默认 B 键
    if type(key) == "string" and rawget(GLOBAL, key) then
        key = GLOBAL[key]
    end
    key = type(key) == "number" and key or 66

    TheInput:AddKeyDownHandler(key, function()
        if TheFrontEnd and TheFrontEnd:GetFocusWidget() then
            return
        end
        OnKeyPressed()
    end)
end

-- 游戏加载完成后初始化
AddSimPostInit(Setup)
