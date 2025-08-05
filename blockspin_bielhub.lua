
-- Biblioteca de UI
local Rayfield = loadstring(game:HttpGet("https://raw.githubusercontent.com/shlexware/Rayfield/main/source.lua"))()

-- Janela principal
local Window = Rayfield:CreateWindow({
    Name = "🔥 Biel Hub - BlockSpin v1.0",
    LoadingTitle = "Biel tá dominando...",
    LoadingSubtitle = "Aimbot + ESP + Buffs",
    ConfigurationSaving = {
        Enabled = true,
        FolderName = "BielHub",
        FileName = "blockspin_config"
    },
    Discord = {
        Enabled = false
    },
    KeySystem = false,
})

-- COMBAT
local CombatTab = Window:CreateTab("⚔️ Combat", 4483362458)

local AimbotToggle = CombatTab:CreateToggle({
    Name = "Aimbot",
    CurrentValue = false,
    Flag = "AimbotToggle",
    Callback = function(Value)
        getgenv().Aimbot = Value
    end,
})

local ShowFOVToggle = CombatTab:CreateToggle({
    Name = "Show FOV Circle",
    CurrentValue = false,
    Flag = "ShowFOV",
    Callback = function(Value)
        getgenv().ShowFOV = Value
    end,
})

-- ESP
local ESPTab = Window:CreateTab("👁️ ESP", 4483362458)
local ESPToggle = ESPTab:CreateToggle({
    Name = "Enable ESP (Wallhack)",
    CurrentValue = false,
    Flag = "ESPToggle",
    Callback = function(Value)
        getgenv().ESP = Value
    end,
})

-- CHARACTER
local CharTab = Window:CreateTab("🏃 Character", 4483362458)
CharTab:CreateSlider({
    Name = "Speed",
    Range = {16, 150},
    Increment = 1,
    Suffix = "Speed",
    CurrentValue = 16,
    Flag = "SpeedSlider",
    Callback = function(Value)
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = Value
    end,
})

CharTab:CreateSlider({
    Name = "Jump Power",
    Range = {50, 200},
    Increment = 5,
    Suffix = "Jump",
    CurrentValue = 50,
    Flag = "JumpSlider",
    Callback = function(Value)
        game.Players.LocalPlayer.Character.Humanoid.JumpPower = Value
    end,
})
