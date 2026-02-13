-- LOAD UI
local success = pcall(function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/daucobonhi/Ui-Redz-V2/refs/heads/main/UiREDzV2.lua", true))()
end)

if not success then
    warn("UI Load lỗi")
    return
end


-- CREATE WINDOW
local Window = MakeWindow({
    Hub = {
        Title = "Hutieu Hub",
        Animation = "HUTieuV8"
    },

    Key = {
        KeySystem = false,
        Title = "Key System",
        Description = "",
        KeyLink = "https://pastefy.app/i5GnuLxL/raw",
        Keys = {"HubNoobie"},

        Notifi = {
            Notifications = true,
            CorrectKey = "Running Script...",
            Incorrectkey = "Wrong Key",
            CopyKeyLink = "Copied"
        }
    }
})

---------------------------------------------------
-- TAB FARM
---------------------------------------------------

local FarmTab = Window:MakeTab({Name = "Farm"})

FarmTab:AddToggle({
    Name = "Auto Chest",
    Default = false,
    Callback = function(v)
        print("Auto Chest:", v)
    end
})

FarmTab:AddToggle({
    Name = "Auto Level",
    Default = false,
    Callback = function(v)
        print("Auto Level:", v)
    end
})

FarmTab:AddToggle({
    Name = "Auto Boss",
    Default = false,
    Callback = function(v)
        print("Auto Boss:", v)
    end
})

---------------------------------------------------
-- TAB TELEPORT
---------------------------------------------------

local TeleportTab = Window:MakeTab({Name = "Teleport"})

TeleportTab:AddButton({
    Name = "Teleport To Island",
    Callback = function()
        print("Teleport")
    end
})

---------------------------------------------------
-- TAB PLAYER
---------------------------------------------------

local PlayerTab = Window:MakeTab({Name = "Player"})

PlayerTab:AddSlider({
    Name = "WalkSpeed",
    Min = 16,
    Max = 200,
    Default = 16,
    Callback = function(v)
        local player = game.Players.LocalPlayer
        if player.Character and player.Character:FindFirstChild("Humanoid") then
            player.Character.Humanoid.WalkSpeed = v
        end
    end
})

PlayerTab:AddSlider({
    Name = "Jump Power",
    Min = 50,
    Max = 200,
    Default = 50,
    Callback = function(v)
        local player = game.Players.LocalPlayer
        if player.Character and player.Character:FindFirstChild("Humanoid") then
            player.Character.Humanoid.JumpPower = v
        end
    end
})

---------------------------------------------------
-- TAB SETTINGS
---------------------------------------------------

local SettingTab = Window:MakeTab({Name = "Settings"})

SettingTab:AddButton({
    Name = "Rejoin Server",
    Callback = function()
        game:GetService("TeleportService"):Teleport(game.PlaceId)
    end
})