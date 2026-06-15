-- Sena FPS Booster & Anti-Lag GUI
-- Designed for Delta Executor (Universal)

local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local UICorner = Instance.new("UICorner")
local Title = Instance.new("TextLabel")
local ToggleButton = Instance.new("TextButton")
local ButtonCorner = Instance.new("UICorner")
local StatusLabel = Instance.new("TextLabel")
local CreditLabel = Instance.new("TextLabel")

-- ڕێکخستنی شاشەی سەرەکی مینوەکە
ScreenGui.Name = "SenaGui"
ScreenGui.Parent = game:GetService("CoreGui") or game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- دیزاینی چوارچێوەی گشتی (Main Frame)
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 35) -- ڕەنگێکی ڕاقی تۆخ
MainFrame.Position = UDim2.new(0.35, 0, 0.3, 0)
MainFrame.Size = UDim2.new(0, 320, 0, 220)
MainFrame.Active = true
MainFrame.Draggable = true -- دەتوانیت بە شاشەکەدا بیجوڵێنیت

UICorner.CornerRadius = UDim.new(0, 15)
UICorner.Parent = MainFrame

-- ناونیشانی مینوەکە (Sena)
Title.Name = "Title"
Title.Parent = MainFrame
Title.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Title.BackgroundTransparency = 1.000
Title.Position = UDim2.new(0, 0, 0.05, 0)
Title.Size = UDim2.new(1, 0, 0, 40)
Title.Font = Enum.Font.GothamBold
Title.Text = "SENA FPS BOOSTER"
Title.TextColor3 = Color3.fromRGB(0, 210, 255) -- ڕەنگی شینی گەشاوە
Title.TextSize = 22.000

-- بارودۆخی سکریپتەکە (Status)
StatusLabel.Name = "StatusLabel"
StatusLabel.Parent = MainFrame
StatusLabel.BackgroundTransparency = 1.000
StatusLabel.Position = UDim2.new(0, 0, 0.25, 0)
StatusLabel.Size = UDim2.new(1, 0, 0, 30)
StatusLabel.Font = Enum.Font.Gotham
StatusLabel.Text = "Status: Disabled"
StatusLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
StatusLabel.TextSize = 14.000

-- دوگمەی پێکردن و کوژاندنەوە (Toggle Button)
ToggleButton.Name = "ToggleButton"
ToggleButton.Parent = MainFrame
ToggleButton.BackgroundColor3 = Color3.fromRGB(240, 50, 50) -- سەرەتا سوورە (OFF)
ToggleButton.Position = UDim2.new(0.1, 0, 0.45, 0)
ToggleButton.Size = UDim2.new(0, 256, 0, 50)
ToggleButton.Font = Enum.Font.GothamBold
ToggleButton.Text = "TURN ON FPS BOOSTER"
ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleButton.TextSize = 16.000

ButtonCorner.CornerRadius = UDim.new(0, 10)
ButtonCorner.Parent = ToggleButton

-- ژێرنووس (Credit)
CreditLabel.Name = "CreditLabel"
CreditLabel.Parent = MainFrame
CreditLabel.BackgroundTransparency = 1.000
CreditLabel.Position = UDim2.new(0, 0, 0.82, 0)
CreditLabel.Size = UDim2.new(1, 0, 0, 20)
CreditLabel.Font = Enum.Font.Gotham
CreditLabel.Text = "Premium Smooth Performance Script"
CreditLabel.TextColor3 = Color3.fromRGB(100, 100, 120)
CreditLabel.TextSize = 11.000

--- ⚙️ بەشی کۆد و کارکردنی دوگمەکە (Logic)

local IsEnabled = false
local OriginalMaterials = {}

-- پاشەکەوتکردنی دیزاینی ئەسڵی یارییەکە بۆ کاتی کوژاندنەوە
local function SaveOriginals()
    for _, obj in pairs(workspace:GetDescendants()) do
        if obj:IsA("BasePart") and not OriginalMaterials[obj] then
            OriginalMaterials[obj] = {
                Material = obj.Material,
                CastShadow = obj.CastShadow
            }
        end
    end
end

-- فرمانی پاککردنەوە و بەرزکردنەوەی FPS
local function EnableFPSBooster()
    settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
    game:GetService("Lighting").GlobalShadows = false
    
    for _, v in pairs(game:GetService("Lighting"):GetChildren()) do
        if v:IsA("BlurEffect") or v:IsA("SunRaysEffect") or v:IsA("ColorCorrectionEffect") or v:IsA("BloomEffect") or v:IsA("DepthOfFieldEffect") then
            v.Enabled = false
        end
    end

    for _, obj in pairs(workspace:GetDescendants()) do
        if obj:IsA("BasePart") then
            obj.Material = Enum.Material.SmoothPlastic
            obj.CastShadow = false
        elseif obj:IsA("Decal") or obj:IsA("Texture") then
            obj.Transparency = 1 -- وێنەکان دادەخات بۆ کەمکردنەوەی لاگ
        elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") then
            obj.Enabled = false
        end
    end
    if setfpscap then setfpscap(144) end
end

-- فرمانی گەڕاندنەوەی گرافیک بۆ دۆخی ئاسایی (کاتی کوژاندنەوە)
local function DisableFPSBooster()
    settings().Rendering.QualityLevel = Enum.QualityLevel.Automatic
    game:GetService("Lighting").GlobalShadows = true
    
    for _, v in pairs(game:GetService("Lighting"):GetChildren()) do
        if v:IsA("BlurEffect") or v:IsA("SunRaysEffect") or v:IsA("ColorCorrectionEffect") or v:IsA("BloomEffect") or v:IsA("DepthOfFieldEffect") then
            v.Enabled = true
        end
    end

    for obj, props in pairs(OriginalMaterials) do
        if obj and obj.Parent then
            obj.Material = props.Material
            obj.CastShadow = props.CastShadow
        end
    end
    
    for _, obj in pairs(workspace:GetDescendants()) do
        if obj:IsA("Decal") or obj:IsA("Texture") then
            obj.Transparency = 0
        elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") then
            obj.Enabled = true
        end
    end
    if setfpscap then setfpscap(60) end
end

-- کلیل کردن لە دوگمەکە
ToggleButton.MouseButton1Click:Connect(function()
    IsEnabled = not IsEnabled
    if IsEnabled then
        SaveOriginals()
        EnableFPSBooster()
        -- گۆڕینی ڕەنگ و تێکستی دوگمەکە بۆ دۆخی چالاک
        ToggleButton.BackgroundColor3 = Color3.fromRGB(46, 204, 113) -- ڕەنگی سەوز (ON)
        ToggleButton.Text = "TURN OFF FPS BOOSTER"
        StatusLabel.Text = "Status: Anti-Lag Enabled (Super Smooth)"
        StatusLabel.TextColor3 = Color3.fromRGB(46, 204, 113)
    else
        DisableFPSBooster()
        -- گۆڕینی ڕەنگ و تێکستی دوگمەکە بۆ دۆخی ناچالاک
        ToggleButton.BackgroundColor3 = Color3.fromRGB(240, 50, 50) -- ڕەنگی سوور (OFF)
        ToggleButton.Text = "TURN ON FPS BOOSTER"
        StatusLabel.Text = "Status: Disabled"
        StatusLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
    end
end)
