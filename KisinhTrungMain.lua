local OrionLib = loadstring(game:HttpGet(('https://raw.githubusercontent.com/shlexware/Orion/main/source')))()

_G.SelectedWeapon = "Cận Chiến"
_G.AutoFarmLevel = false
_G.BringMob = true
_G.FastAttack = true
_G.FarmRadius = 150

local Players = game:GetService("Players")
local VirtualUser = game:GetService("VirtualUser")
local TeleportService = game:GetService("TeleportService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Lighting = game:GetService("Lighting")
local HttpService = game:GetService("HttpService")

local Player = Players.LocalPlayer
local LocalChar = Player.Character or Player.CharacterAdded:Wait()

Player.Idled:Connect(function()
    VirtualUser:CaptureController()
    VirtualUser:ClickButton2(Vector2.new())
end)

Player.CharacterAdded:Connect(function(char)
    LocalChar = char
end)

local function EquipWeapon()
    pcall(function()
        if LocalChar and not LocalChar:FindFirstChildOfClass("Tool") then
            local ToolName = ""
            if _G.SelectedWeapon == "Cận Chiến" then ToolName = "Melee"
            elseif _G.SelectedWeapon == "Kiếm" then ToolName = "Sword"
            elseif _G.SelectedWeapon == "Trái Ác Quỷ" then ToolName = "Blox Fruit" end
            for _, v in pairs(Player.Backpack:GetChildren()) do
                if v:IsA("Tool") and v.ToolTip == ToolName then
                    LocalChar.Humanoid:EquipTool(v)
                    break
                end
            end
        end
    end)
end

local function BananaFastAttack()
    pcall(function()
        if _G.FastAttack and LocalChar:FindFirstChildOfClass("Tool") then
            local CombatRemote = ReplicatedStorage:FindFirstChild("RigControllerByRemote") or ReplicatedStorage:FindFirstChild("WeaponSystem")
            if CombatRemote then CombatRemote:FireServer("WeaponActivate") end
            VirtualUser:CaptureController()
            VirtualUser:ClickButton1(Vector2.new())
        end
    end)
end

task.spawn(function()
    while true do
        task.wait()
        if _G.AutoFarmLevel and LocalChar:FindFirstChild("HumanoidRootPart") then
            pcall(function()
                local EnemiesFolder = game.Workspace:FindFirstChild("Enemies") or game.Workspace:FindFirstChild("Mobs")
                if not EnemiesFolder then return end
                
                local TargetMob = nil
                local MinDistance = _G.FarmRadius
                local MyPos = LocalChar.HumanoidRootPart.Position
                
                for _, mob in pairs(EnemiesFolder:GetChildren()) do
                    if mob:FindFirstChild("Humanoid") and mob.Humanoid.Health > 0 and mob:FindFirstChild("HumanoidRootPart") then
                        local dist = (mob.HumanoidRootPart.Position - MyPos).Magnitude
                        if dist < MinDistance then
                            MinDistance = dist
                            TargetMob = mob
                        end
                    end
                end
                
                if TargetMob then
                    EquipWeapon()
                    if _G.BringMob then
                        for _, mob in pairs(EnemiesFolder:GetChildren()) do
                            if mob:FindFirstChild("Humanoid") and mob.Humanoid.Health > 0 and mob:FindFirstChild("HumanoidRootPart") then
                                if (mob.HumanoidRootPart.Position - TargetMob.HumanoidRootPart.Position).Magnitude < 200 then
                                    mob.HumanoidRootPart.CanCollide = false
                                    mob.HumanoidRootPart.CFrame = TargetMob.HumanoidRootPart.CFrame
                                    if mob.Humanoid:FindFirstChild("Animator") then mob.Humanoid.Animator:Destroy() end
                                end
                            end
                        end
                    end
                    LocalChar.HumanoidRootPart.CFrame = TargetMob.HumanoidRootPart.CFrame * CFrame.new(0, 5, 0)
                    BananaFastAttack()
                end
            end)
        end
    end
end)

local Window = OrionLib:MakeWindow({
    Name = "🍌 KÍ SINH TRÙNG PREMIUM V4 | TÁC GIẢ: LÊ VĂN DŨNG", 
    HidePremium = false, 
    SaveConfig = false,
    IntroText = "GRAVITY BANANA METHOD"
})

local TabFarming  = Window:MakeTab({ Name = "🌾 Farming", Icon = "rbxassetid://4483345998" })
local TabBone     = Window:MakeTab({ Name = "☠️ Bone & Katakuri", Icon = "rbxassetid://4483345998" })
local TabElite    = Window:MakeTab({ Name = "👹 Elite & Raid Boss", Icon = "rbxassetid://4483345998" })
local TabRaid     = Window:MakeTab({ Name = "🔮 Auto Raid", Icon = "rbxassetid://4483345998" })
local TabSea      = Window:MakeTab({ Name = "🌊 Sea Event", Icon = "rbxassetid://4483345998" })
local TabSwords   = Window:MakeTab({ Name = "🗡️ Swords Quest", Icon = "rbxassetid://4483345998" })
local TabRaceV4   = Window:MakeTab({ Name = "🧬 Race V4", Icon = "rbxassetid://4483345998" })
local TabFruit    = Window:MakeTab({ Name = "🍒 Devil Fruit", Icon = "rbxassetid://4483345998" })
local TabVisual   = Window:MakeTab({ Name = "👁️ Visual & ESP", Icon = "rbxassetid://4483345998" })
local TabMovement = Window:MakeTab({ Name = "💨 Movement", Icon = "rbxassetid://4483345998" })
local TabSystem   = Window:MakeTab({ Name = "⚙️ System Tools", Icon = "rbxassetid://4483345998" })

TabFarming:AddSection({ Name = "Cấu Hình Farm Gốc" })
TabFarming:AddDropdown({
    Name = "Chọn Vũ Khí Sử Dụng",
    Default = "Cận Chiến",
    Options = {"Cận Chiến", "Kiếm", "Trái Ác Quỷ"},
    Callback = function(Value) _G.SelectedWeapon = Value end
})
TabFarming:AddToggle({ Name = "Bật Auto Farm Quái Cận Kề", Default = false, Callback = function(Value) _G.AutoFarmLevel = Value end })
TabFarming:AddToggle({ Name = "Gom Quái (Bring Mob)", Default = true, Callback = function(Value) _G.BringMob = Value end })
TabFarming:AddToggle({ Name = "Tốc Độ Đấm Nhanh (Fast Attack)", Default = true, Callback = function(Value) _G.FastAttack = Value end })
TabFarming:AddSlider({
    Name = "Khoảng Cách Quét Quái", Min = 50, Max = 500, Default = 150, Color = Color3.fromRGB(255,255,255), Increment = 25, ValueName = "m",
    Callback = function(Value) _G.FarmRadius = Value end
})

TabBone:AddSection({ Name = "Premium Option" })
TabBone:AddButton({ Name = "Auto Farm Bones (Chờ cập nhật)", Callback = function() end })

TabElite:AddSection({ Name = "Premium Option" })
TabElite:AddButton({ Name = "Auto Elite Hunter (Chờ cập nhật)", Callback = function() end })

TabRaid:AddSection({ Name = "Premium Option" })
TabRaid:AddButton({ Name = "Auto Raid Dungeon (Chờ cập nhật)", Callback = function() end })

TabSea:AddSection({ Name = "Premium Option" })
TabSea:AddButton({ Name = "Auto Săn Sea Beast (Chờ cập nhật)", Callback = function() end })

TabSwords:AddSection({ Name = "Premium Option" })
TabSwords:AddButton({ Name = "Auto Quest CDK (Chờ cập nhật)", Callback = function() end })

TabRaceV4:AddSection({ Name = "Premium Option" })
TabRaceV4:AddButton({ Name = "Auto Trial V4 (Chờ cập nhật)", Callback = function() end })

TabFruit:AddSection({ Name = "Premium Option" })
TabFruit:AddButton({ Name = "Auto Nhặt Trái Ác Quỷ (Chờ cập nhật)", Callback = function() end })

TabVisual:AddSection({ Name = "Hệ Thống Định Vị" })
TabVisual:AddButton({ Name = "Bật Định Vị Người Chơi (ESP)", Callback = function() end })

TabMovement:AddSection({ Name = "Tọa Độ" })
TabMovement:AddSlider({
    Name = "Tốc Độ Chạy (WalkSpeed)", Min = 16, Max = 300, Default = 16, Color = Color3.fromRGB(0,255,0), Increment = 5, ValueName = "Speed",
    Callback = function(Value) if LocalChar:FindFirstChild("Humanoid") then LocalChar.Humanoid.WalkSpeed = Value end end
})

TabSystem:AddSection({ Name = "Tối Ưu Máy Chủ" })
TabSystem:AddButton({ Name = "Kích Hoạt Siêu Giảm Lag", Callback = function()
    for _, effect in pairs({"Effect", "ParticleEmitter", "Smoke", "Fire", "Sparkles", "Decal", "Texture"}) do
        for _, v in pairs(game.Workspace:GetDescendants()) do if v:IsA(effect) or (v.Name and v.Name:lower():find(effect:lower())) then v:Destroy() end end
    end
    Lighting.GlobalShadows = false
    Lighting.FogEnd = 99999
end })
TabSystem:AddButton({ Name = "Vào Lại Server (Rejoin)", Callback = function() TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, Player) end })
TabSystem:AddButton({ Name = "Chuyển Server (Server Hop)", Callback = function()
    pcall(function()
        local url = "https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=50"
        local data = HttpService:JSONDecode(game:HttpGet(url))
        for _, server in pairs(data.data) do
            if server.playing < server.maxPlayers and server.id ~= game.JobId then
                TeleportService:TeleportToPlaceInstance(game.PlaceId, server.id, Player)
                break
            end
        end
    end)
end })

OrionLib:Init()
