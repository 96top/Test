-- =====================================================================
-- تصميم واجهة R 3 D - نظام الميزات الشامل
-- الصانع: R 3 D
-- مفتاح الدخول الصحيح: 121
-- =====================================================================

local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- إزالة الواجهة القديمة إن وجدت لتجنب التكرار
if CoreGui:FindFirstChild("R3D_MainUI") then
    CoreGui.R3D_MainUI:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "R3D_MainUI"
ScreenGui.Parent = CoreGui

-- =====================================================================
-- 1. نافذة تسجيل الدخول (Login System)
-- =====================================================================
local LoginFrame = Instance.new("Frame")
LoginFrame.Name = "LoginFrame"
LoginFrame.Size = UDim2.new(0, 320, 0, 220)
LoginFrame.Position = UDim2.new(0.5, -160, 0.5, -110)
LoginFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
LoginFrame.BorderSizePixel = 0
LoginFrame.Parent = ScreenGui

local LoginCorner = Instance.new("UICorner")
LoginCorner.CornerRadius = UDim.new(0, 8)
LoginCorner.Parent = LoginFrame

-- تأثير حدود أنيقة باللون الأحمر الداكن (مستوحى من ديث نوت)
local LoginStroke = Instance.new("UIStroke")
LoginStroke.Color = Color3.fromRGB(180, 0, 0)
LoginStroke.Thickness = 2
LoginStroke.Parent = LoginFrame

-- عنوان الواجهة في شاشة الدخول
local LoginTitle = Instance.new("TextLabel")
LoginTitle.Size = UDim2.new(1, 0, 0, 50)
LoginTitle.BackgroundTransparency = 1
LoginTitle.Text = "R 3 D • LOGIN"
LoginTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
LoginTitle.TextSize = 22
LoginTitle.Font = Enum.Font.GothamBold
LoginTitle.Parent = LoginFrame

-- حقل إدخال المفتاح
local KeyInput = Instance.new("TextBox")
KeyInput.Size = UDim2.new(0.8, 0, 0, 40)
KeyInput.Position = UDim2.new(0.1, 0, 0.35, 0)
KeyInput.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
KeyInput.PlaceholderText = "أدخل المفتاح هنا (121)..."
KeyInput.Text = ""
KeyInput.TextColor3 = Color3.fromRGB(220, 220, 220)
KeyInput.PlaceholderColor3 = Color3.fromRGB(100, 100, 100)
KeyInput.TextSize = 14
KeyInput.Font = Enum.Font.Code
KeyInput.Parent = LoginFrame

local KeyCorner = Instance.new("UICorner")
KeyCorner.CornerRadius = UDim.new(0, 6)
KeyCorner.Parent = KeyInput

-- زر الدخول
local LoginBtn = Instance.new("TextButton")
LoginBtn.Size = UDim2.new(0.8, 0, 0, 40)
LoginBtn.Position = UDim2.new(0.1, 0, 0.65, 0)
LoginBtn.BackgroundColor3 = Color3.fromRGB(180, 0, 0)
LoginBtn.Text = "تسجيل الدخول"
LoginBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
LoginBtn.TextSize = 16
LoginBtn.Font = Enum.Font.GothamBold
LoginBtn.Parent = LoginFrame

local BtnCorner = Instance.new("UICorner")
BtnCorner.CornerRadius = UDim.new(0, 6)
BtnCorner.Parent = LoginBtn

-- اسم الصانع أسفل نافذة الدخول
local MakerLabelLogin = Instance.new("TextLabel")
MakerLabelLogin.Size = UDim2.new(1, 0, 0, 25)
MakerLabelLogin.Position = UDim2.new(0, 0, 0.86, 0)
MakerLabelLogin.BackgroundTransparency = 1
MakerLabelLogin.Text = "Created By : R 3 D"
MakerLabelLogin.TextColor3 = Color3.fromRGB(120, 120, 120)
MakerLabelLogin.TextSize = 12
MakerLabelLogin.Font = Enum.Font.GothamSemibold
MakerLabelLogin.Parent = LoginFrame

-- =====================================================================
-- 2. اللوحة الرئيسية (Main Menu - تظهر بعد إدخال المفتاح الصحيح)
-- =====================================================================
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 450, 0, 320)
MainFrame.Position = UDim2.new(0.5, -225, 0.5, -160)
MainFrame.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
MainFrame.BorderSizePixel = 0
MainFrame.Visible = --[[ مخفية حتى يتم تسجيل الدخول ]] false
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 10)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(200, 0, 0)
MainStroke.Thickness = 2
MainStroke.Parent = MainFrame

-- خلفية جمالية تحمل اسم R 3 D (Watermark الخلفية الكبيرة)
local WatermarkBg = Instance.new("TextLabel")
WatermarkBg.Size = UDim2.new(1, 0, 1, 0)
WatermarkBg.BackgroundTransparency = 1
WatermarkBg.Text = "R 3 D"
WatermarkBg.TextColor3 = Color3.fromRGB(30, 30, 30) -- لون خافت جداً لتكون خلفية
WatermarkBg.TextSize = 75
WatermarkBg.Font = Enum.Font.GothamBlack
WatermarkBg.ZIndex = 0
WatermarkBg.Parent = MainFrame

-- شريط العنوان العلوي
local TopBar = Instance.new("Frame")
TopBar.Size = UDim2.new(1, 0, 0, 40)
TopBar.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
TopBar.BorderSizePixel = 0
TopBar.Parent = MainFrame

local TopCorner = Instance.new("UICorner")
TopCorner.CornerRadius = UDim.new(0, 10)
TopCorner.Parent = TopBar

local TitleMain = Instance.new("TextLabel")
TitleMain.Size = UDim2.new(1, -20, 1, 0)
TitleMain.Position = UDim2.new(0, 15, 0, 0)
TitleMain.BackgroundTransparency = 1
TitleMain.Text = "R 3 D • DEATH NOTE HUB"
TitleMain.TextColor3 = Color3.fromRGB(240, 240, 240)
TitleMain.TextSize = 16
TitleMain.Font = Enum.Font.GothamBold
TitleMain.TextXAlignment = Enum.TextXAlignment.Left
TitleMain.Parent = TopBar

-- توقيع الصانع في الأسفل داخل القائمة الرئيسية
local MakerLabelMain = Instance.new("TextLabel")
MakerLabelMain.Size = UDim2.new(1, 0, 0, 25)
MakerLabelMain.Position = UDim2.new(0, 0, 0.9, 0)
MakerLabelMain.BackgroundTransparency = 1
MakerLabelMain.Text = "Made with Dark Power By : R 3 D"
MakerLabelMain.TextColor3 = Color3.fromRGB(150, 0, 0)
MakerLabelMain.TextSize = 12
MakerLabelMain.Font = Enum.Font.GothamBold
MakerLabelMain.Parent = MainFrame

-- حاوية الأزرار والخصائص
FeaturesContainer = Instance.new("ScrollingFrame")
FeaturesContainer.Size = UDim2.new(1, -20, 1, -85)
FeaturesContainer.Position = UDim2.new(0, 10, 0, 50)
FeaturesContainer.BackgroundTransparency = 1
FeaturesContainer.BorderSizePixel = 0
FeaturesContainer.CanvasSize = UDim2.new(0, 0, 0, 250)
FeaturesContainer.ScrollBarThickness = 4
FeaturesContainer.Parent = MainFrame

local UIListLayout = Instance.new("UIListLayout")
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Padding = UDim.new(0, 10)
UIListLayout.Parent = FeaturesContainer

-- دالة مساعدة لإنشاء أزرار التفعيل (Toggles)
local function CreateToggle(name, callback)
    local ToggleBtn = Instance.new("TextButton")
    ToggleBtn.Size = UDim2.new(1, 0, 0, 45)
    ToggleBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    ToggleBtn.Text = "  [ OFF ] " .. name
    ToggleBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
    ToggleBtn.TextSize = 14
    ToggleBtn.Font = Enum.Font.GothamSemibold
    ToggleBtn.TextXAlignment = Enum.TextXAlignment.Left
    ToggleBtn.Parent = FeaturesContainer
    
    local TCorner = Instance.new("UICorner")
    TCorner.CornerRadius = UDim.new(0, 6)
    TCorner.Parent = ToggleBtn
    
    local enabled = false
    ToggleBtn.MouseButton1Click:Connect(function()
        enabled = not enabled
        if enabled then
            ToggleBtn.Text = "  [ ON ] " .. name
            ToggleBtn.TextColor3 = Color3.fromRGB(0, 255, 100)
            ToggleBtn.BackgroundColor3 = Color3.fromRGB(30, 15, 15)
        else
            ToggleBtn.Text = "  [ OFF ] " .. name
            ToggleBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
            ToggleBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
        end
        callback(enabled)
    end)
end

-- =====================================================================
-- 3. إضافة الميزات المطلوبة (Aimbot, Silent Aim, ESP, WalkSpeed)
-- =====================================================================

-- 1. Aimbot
CreateToggle("Aimbot (تفعيل التصويب الآلي)", function(state)
    print("Aimbot Status: " .. tostring(state))
    -- ضع كود الـ Aimbot الخاص بك هنا
end)

-- 2. Silent Aim
CreateToggle("Silent Aim (التصويب الصامت)", function(state)
    print("Silent Aim Status: " .. tostring(state))
    -- ضع كود الـ Silent Aim الخاص بك هنا
end)

-- 3. ESP
CreateToggle("ESP (كشف اللاعبين)", function(state)
    print("ESP Status: " .. tostring(state))
    -- ضع كود الـ ESP الخاص بك هنا
end)

-- 4. WalkSpeed (سرعة الحركة)
CreateToggle("Speed Boost (سرعة الحركة الخارقة)", function(state)
    if state then
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
            LocalPlayer.Character.Humanoid.WalkSpeed = 50
        end
    else
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
            LocalPlayer.Character.Humanoid.WalkSpeed = 16
        end
    end
end)

-- =====================================================================
-- 4. برمجة التحقق من المفتاح (Login Logic)
-- =====================================================================
LoginBtn.MouseButton1Click:Connect(function()
    if KeyInput.Text == "121" then
        -- مفتاح صحيح: إخفاء نافذة الدخول وإظهار اللوحة الرئيسية
        LoginFrame.Visible = false
        MainFrame.Visible = true
    else
        -- مفتاح خاطئ: تأثير اهتزاز أو تغيير لون الخط للتنبيه
        KeyInput.Text = ""
        KeyInput.PlaceholderText = "المفتاح خطأ! أعد المحاولة (121)"
        KeyInput.PlaceholderColor3 = Color3.fromRGB(255, 0, 0)
    end
end)
