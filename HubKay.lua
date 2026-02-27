local player = game.Players.LocalPlayer
local mouse = player:GetMouse()
local uis = game:GetService("UserInputService")
local runService = game:GetService("RunService")

-- TẠO GIAO DIỆN
local screenGui = Instance.new("ScreenGui", player.PlayerGui)
screenGui.Name = "SuperModMenu"

-- 1. NÚT MỞ MENU (KHUNG NHỎ)
local openBtn = Instance.new("TextButton", screenGui)
openBtn.Size = UDim2.new(0, 60, 0, 30)
openBtn.Position = UDim2.new(0, 10, 0.4, 0)
openBtn.Text = "MENU"
openBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
openBtn.TextColor3 = Color3.new(1, 1, 1)

-- 2. KHUNG CHÍNH
local main = Instance.new("Frame", screenGui)
main.Size = UDim2.new(0, 220, 0, 230)
main.Position = UDim2.new(0.5, -110, 0.5, -115)
main.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
main.Visible = false
main.Active = true
main.Draggable = true

local title = Instance.new("TextLabel", main)
title.Size = UDim2.new(1, 0, 0, 30)
title.Text = "SPEED & INF JUMP"
title.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
title.TextColor3 = Color3.new(1, 1, 1)

-- 3. THANH KÉO TỐC ĐỘ (SLIDER)
local speedLabel = Instance.new("TextLabel", main)
speedLabel.Text = "Tốc độ: 16"
speedLabel.Position = UDim2.new(0, 10, 0, 45)
speedLabel.Size = UDim2.new(0, 200, 0, 20)
speedLabel.BackgroundTransparency = 1
speedLabel.TextColor3 = Color3.new(1, 1, 1)

local sliderFrame = Instance.new("Frame", main)
sliderFrame.Size = UDim2.new(0, 180, 0, 8)
sliderFrame.Position = UDim2.new(0, 20, 0, 75)
sliderFrame.BackgroundColor3 = Color3.fromRGB(70, 70, 70)

local sliderBtn = Instance.new("TextButton", sliderFrame)
sliderBtn.Size = UDim2.new(0, 16, 0, 16)
sliderBtn.Position = UDim2.new(0, 0, 0.5, -8)
sliderBtn.Text = ""
sliderBtn.BackgroundColor3 = Color3.fromRGB(0, 255, 120)

-- 4. NÚT NHẢY VÔ HẠN (CÓ LỰC ĐẨY)
local infJumpBtn = Instance.new("TextButton", main)
infJumpBtn.Size = UDim2.new(0, 180, 0, 50)
infJumpBtn.Position = UDim2.new(0, 20, 0, 110)
infJumpBtn.Text = "NHẢY VÔ HẠN: TẮT"
infJumpBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
infJumpBtn.TextColor3 = Color3.new(1, 1, 1)

-- BIẾN LOGIC
local infJumpActive = false
local dragging = false

-- ĐÓNG MỞ
openBtn.MouseButton1Click:Connect(function() main.Visible = not main.Visible end)

-- XỬ LÝ SLIDER TỐC ĐỘ (MAX 500)
sliderBtn.MouseButton1Down:Connect(function() dragging = true end)
uis.InputEnded:Connect(function(input) 
    if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end 
end)

runService.RenderStepped:Connect(function()
    if dragging then
        local mousePos = math.clamp((mouse.X - sliderFrame.AbsolutePosition.X) / sliderFrame.AbsoluteSize.X, 0, 1)
        sliderBtn.Position = UDim2.new(mousePos, -8, 0.5, -8)
        local speed = math.floor(mousePos * 500)
        if speed < 16 then speed = 16 end
        speedLabel.Text = "Tốc độ: "..speed
        if player.Character and player.Character:FindFirstChild("Humanoid") then
            player.Character.Humanoid.WalkSpeed = speed
        end
    end
end)

-- XỬ LÝ NHẢY VÔ HẠN + LỰC ĐẨY
infJumpBtn.MouseButton1Click:Connect(function()
    infJumpActive = not infJumpActive
    infJumpBtn.Text = infJumpActive and "NHẢY VÔ HẠN: BẬT" or "NHẢY VÔ HẠN: TẮT"
    infJumpBtn.BackgroundColor3 = infJumpActive and Color3.fromRGB(0, 180, 0) or Color3.fromRGB(60, 60, 60)
end)

uis.JumpRequest:Connect(function()
    if infJumpActive and player.Character then
        local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
        local rootPart = player.Character:FindFirstChild("HumanoidRootPart")
        
        if humanoid and rootPart then
            -- Tạo lực đẩy nhẹ lên trên khi nhảy
            rootPart.Velocity = Vector3.new(rootPart.Velocity.X, 60, rootPart.Velocity.Z)
            humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end)