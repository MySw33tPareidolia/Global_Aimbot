local _0x6B5D = game:GetService("Players")
local _0x8307 = game:GetService("RunService")
local _0x01E3 = game:GetService("UserInputService")
local _0x8CD9 = _0x6B5D.LocalPlayer
local _0x0769 = _0x8CD9:WaitForChild("PlayerGui")
for _, gui in ipairs(_0x0769:GetChildren()) do
if gui.Name =="XGONGIVEITOYA_GUI"then gui:Destroy() end
endlocal _0x3C11 = false
local _0x8336 = false
local _0xBD0E = false
local _0xBEC2 = false
local _0x31FB = true
local _0xABE2 = false
local _0x2C8D = 15
local _0x8D76 = false
local _0x28C8 = 50local _0x2F48 = falsefunction normal_aimbot()
print("[MINI] start")
local _0x6B5D = game:GetService("Players")
local _0x8307 = game:GetService("RunService")
local _0x6BED = game:GetService("UserInputService")
local _0x8CD9 = _0x6B5D.LocalPlayer
local _0xE1FF = workspace.CurrentCamera
print("[MINI] services OK")
local _0xCC59 = false
_0x6BED.InputBegan:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton2 then _0xCC59 = true end
end)
_0x6BED.InputEnded:Connect(function(i)
if i.UserInputType == Enum.UserInputType.MouseButton2 then _0xCC59 = false end
end)
print("[MINI] input bound")
local function _0x5206()
local _0x3FA1 = workspace.CurrentCamera
if not _0x3FA1 then return nil end
local _0xAA71 = _0x3FA1.CFrame.Position
local _0xF419 = _0x3FA1.CFrame.LookVector
local _0x92C6, _0x03A2 = nil, 0.85
for _, p in ipairs(_0x6B5D:GetPlayers()) do
if p ~= _0x8CD9 and p.Character then
if _0xBEC2 and p.Team and _0x8CD9.Team and p.Team == _0x8CD9.Team then continue end
local _0x9652 = p.Character:FindFirstChild("Head")
if _0x9652 then
local _0x2800 = _0x9652.Position - _0xAA71
if _0x2800.Magnitude > 0.5 and _0x2800.Magnitude < 8000 then
local _0x8AF8 = _0x2800.Unit:Dot(_0xF419)
if _0x8AF8 > _0x03A2 then
_0x03A2 = _0x8AF8
_0x92C6 = _0x9652
end
end
end
end
end
return _0x92C6
end
print("[MINI] target fn defined")
_0x8307.RenderStepped:Connect(function()
if not _0x2F48 then return end
if not _0xCC59 then return end
local _0x3FA1 = workspace.CurrentCamera
if not _0x3FA1 then return end
local _0x3C78 = _0x5206()
if not _0x3C78 then return end
pcall(function()
_0x3FA1.CFrame = CFrame.lookAt(_0x3FA1.CFrame.Position, _0x3C78.Position)
end)
end)
print("[MINI] render loop bound")
_0x8307:BindToRenderStep("MINI_CAM", Enum.RenderPriority.Camera.Value + 1, function()
if not _0x2F48 then return end
if not _0xCC59 then return end
local _0x3FA1 = workspace.CurrentCamera
if not _0x3FA1 then return end
local _0x3C78 = _0x5206()
if not _0x3C78 then return end
pcall(function()
_0x3FA1.CFrame = CFrame.lookAt(_0x3FA1.CFrame.Position, _0x3C78.Position)
end)
end)
print("[MINI] camera bind OK")
print("[MINI] ready - hold RMB")
endfunction StartAimbot()
if _0x3C11 then return end
_0x3C11 = true
_0x2F48 = true
normal_aimbot()
end
function StopAimbot()
if not _0x3C11 then return end
_0x3C11 = false
_0x2F48 = false
pcall(function() _0x8307:UnbindFromRenderStep("MINI_CAM") end)
endlocal _0x99B7 = Instance.new("Folder")
_0x99B7.Name ="XGONGIVEITOYA_ESP"_0x99B7.Parent = workspace
local function _0xCA10(player)
if player.Team and _0x8CD9.Team and player.Team == _0x8CD9.Team then
return Color3.fromRGB(0, 255, 0)
end
return Color3.fromRGB(255, 0, 0)
end
local function _0x9708(_0xE917, color, playerName)
local _0x9A2C = _0xE917:FindFirstChild("HumanoidRootPart")
if not _0x9A2C then return end
local _0x4444 = Instance.new("SelectionBox")
_0x4444.Adornee = _0xE917
_0x4444.Color3 = color
_0x4444.LineThickness = 0.05
_0x4444.Transparency = 0
_0x4444.Parent = _0x99B7
local _0xDCA5 = Instance.new("BillboardGui")
_0xDCA5.Adornee = _0x9A2C
_0xDCA5.Size = UDim2.new(0, 100, 0, 40)
_0xDCA5.StudsOffset = Vector3.new(0, 3, 0)
_0xDCA5.AlwaysOnTop = true
_0xDCA5.Parent = _0x99B7
local _0xFF16 = Instance.new("TextLabel")
_0xFF16.Size = UDim2.new(1, 0, 0.5, 0)
_0xFF16.BackgroundTransparency = 1
_0xFF16.TextColor3 = color
_0xFF16.TextStrokeTransparency = 0
_0xFF16.Text = playerName
_0xFF16.Parent = _0xDCA5
local _0xB4C8 = Instance.new("TextLabel")
_0xB4C8.Size = UDim2.new(1, 0, 0.5, 0)
_0xB4C8.Position = UDim2.new(0, 0, 0.5, 0)
_0xB4C8.BackgroundTransparency = 1
_0xB4C8.TextColor3 = color
_0xB4C8.TextStrokeTransparency = 0
local _0x4E7D = _0xE917:FindFirstChildOfClass("Humanoid")
_0xB4C8.Text ="HP: ".. (_0x4E7D and math.floor(_0x4E7D.Health) or"?")
_0xB4C8.Parent = _0xDCA5
end
local function _0x45E8()
_0x99B7:ClearAllChildren()
if not _0x8336 then return end
for _, p in ipairs(_0x6B5D:GetPlayers()) do
if p ~= _0x8CD9 and p.Character then
_0x9708(p.Character, _0xCA10(p), p.Name)
end
end
end
local _0xD1CF = _0x8307.RenderStepped:Connect(function()
if _0x8336 then _0x45E8() end
end)local _0x3855 = false
local _0x4D37 = nil
local _0xF666 = nil
local _0xCA2B = nil
function EnableBulletSpeed()
if _0x3855 then return end
_0xBD0E = true
_0x3855 = true
_0xCA2B = getrawmetatable and getrawmetatable(game) or nil
if _0xCA2B then
setreadonly(_0xCA2B, false)
_0xF666 = _0xCA2B.__newindex
_0xCA2B.__newindex = newcclosure(function(_0x3C78, k, v)
if typeof(_0x3C78) =="Instance"and _0x3C78:IsA("BasePart") then
local _0x97A4 = string.lower(_0x3C78.Name)
if string.find(_0x97A4,"bullet") or string.find(_0x97A4,"projectile") then
if k =="Velocity"then v = Vector3.new(100000, 0, 0) end
end
end
return _0xF666(_0x3C78, k, v)
end)
setreadonly(_0xCA2B, true)
end
_0x4D37 = _0x8307.Heartbeat:Connect(function()
if not _0xBD0E then return end
for _, part in ipairs(workspace:GetDescendants()) do
local _0x97A4 = string.lower(part.Name)
if part:IsA("BasePart") and (string.find(_0x97A4,"bullet") or string.find(_0x97A4,"projectile")) then
pcall(function() part.Velocity = Vector3.new(100000, 0, 0) end)
end
end
end)
end
function DisableBulletSpeed()
if not _0x3855 then return end
_0xBD0E = false
_0x3855 = false
if _0xCA2B and _0xF666 then
setreadonly(_0xCA2B, false)
_0xCA2B.__newindex = _0xF666
setreadonly(_0xCA2B, true)
_0xF666 = nil
_0xCA2B = nil
end
if _0x4D37 then
_0x4D37:Disconnect()
_0x4D37 = nil
end
endlocal _0x4B81 = nil
local _0x5269 = 0
function StartSpinbot()
if _0x4B81 then return end
_0x4B81 = _0x8307.RenderStepped:Connect(function(dt)
if not _0xABE2 then return end
local _0xE917 = _0x8CD9.Character
if not _0xE917 then return end
local _0x4A06 = _0xE917:FindFirstChild("HumanoidRootPart")
if not _0x4A06 then return end
_0x5269 = (_0x5269 + dt * _0x2C8D) % (math.pi * 2)
local _0xAC22 = CFrame.Angles(0, _0x5269, 0)
pcall(function()
_0x4A06.CFrame = CFrame.new(_0x4A06.Position) * _0xAC22
end)
local _0x3FA1 = workspace.CurrentCamera
if _0x3FA1 then
pcall(function()
_0x3FA1.CFrame = CFrame.new(_0x3FA1.CFrame.Position) * _0xAC22
end)
end
end)
end
function StopSpinbot()
if _0x4B81 then
_0x4B81:Disconnect()
_0x4B81 = nil
end
endlocal _0xCE32 = nil
function StartFly()
if _0xCE32 then return end
_0xCE32 = _0x8307.RenderStepped:Connect(function(dt)
if not _0x8D76 then return end
local _0xE917 = _0x8CD9.Character
if not _0xE917 then return end
local _0x4A06 = _0xE917:FindFirstChild("HumanoidRootPart")
if not _0x4A06 then return end
local _0x3FA1 = workspace.CurrentCamera
if not _0x3FA1 then return end
local _0x4A2B = Vector3.zero
if _0x01E3:IsKeyDown(Enum.KeyCode.W) then _0x4A2B = _0x4A2B + _0x3FA1.CFrame.LookVector end
if _0x01E3:IsKeyDown(Enum.KeyCode.S) then _0x4A2B = _0x4A2B - _0x3FA1.CFrame.LookVector end
if _0x01E3:IsKeyDown(Enum.KeyCode.A) then _0x4A2B = _0x4A2B - _0x3FA1.CFrame.RightVector end
if _0x01E3:IsKeyDown(Enum.KeyCode.D) then _0x4A2B = _0x4A2B + _0x3FA1.CFrame.RightVector end
if _0x01E3:IsKeyDown(Enum.KeyCode.Space) then _0x4A2B = _0x4A2B + Vector3.new(0, 1, 0) end
if _0x01E3:IsKeyDown(Enum.KeyCode.LeftControl) then _0x4A2B = _0x4A2B - Vector3.new(0, 1, 0) end
if _0x4A2B.Magnitude > 0 then
_0x4A2B = _0x4A2B.Unit * _0x28C8
end
pcall(function()
_0x4A06.AssemblyLinearVelocity = _0x4A2B
end)
end)
end
function StopFly()
if _0xCE32 then
_0xCE32:Disconnect()
_0xCE32 = nil
end
endlocal _0xE394 = nil
function UnloadMenu()
print("[XGONGIVEITOYA] Unloading...")
_0x3C11 = false
_0x2F48 = false
pcall(function() _0x8307:UnbindFromRenderStep("MINI_CAM") end)
_0x8336 = false
pcall(function() _0xD1CF:Disconnect() end)
_0x99B7:ClearAllChildren()
_0x99B7:Destroy()
DisableBulletSpeed()
StopSpinbot()
StopFly()
if _0xE394 then
_0xE394:Destroy()
_0xE394 = nil
end
print("[XGONGIVEITOYA] Unloaded successfully.")
end_0xE394 = Instance.new("ScreenGui")
_0xE394.Name ="XGONGIVEITOYA_GUI"_0xE394.ResetOnSpawn = false
_0xE394.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_0xE394.DisplayOrder = 999
_0xE394.Parent = _0x0769
local _0x14EA = Instance.new("Frame")
_0x14EA.Size = UDim2.new(0, 400, 0, 300)
_0x14EA.Position = UDim2.new(0.5, -200, 0.5, -150)
_0x14EA.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
_0x14EA.BorderSizePixel = 0
_0x14EA.Active = true
_0x14EA.Draggable = true
_0x14EA.Parent = _0xE394
local _0xD10F = Instance.new("UICorner")
_0xD10F.CornerRadius = UDim.new(0, 8)
_0xD10F.Parent = _0x14EA
local _0x290B = Instance.new("UIStroke")
_0x290B.Color = Color3.fromRGB(0, 120, 255)
_0x290B.Thickness = 2
_0x290B.Parent = _0x14EA
local _0x7EDC = _0x8307.RenderStepped:Connect(function()
if _0x290B and _0x290B.Parent then
local _0xBF3F = (tick() * 0.15) % 1
_0x290B.Color = Color3.fromHSV(_0xBF3F, 1, 1)
end
end)
local _0x5861 = Instance.new("Frame")
_0x5861.Size = UDim2.new(1, 0, 0, 40)
_0x5861.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
_0x5861.Parent = _0x14EA
local _0x8B50 = Instance.new("TextLabel")
_0x8B50.Size = UDim2.new(1, -20, 1, 0)
_0x8B50.Position = UDim2.new(0, 10, 0, 0)
_0x8B50.BackgroundTransparency = 1
_0x8B50.TextColor3 = Color3.fromRGB(255, 255, 255)
_0x8B50.Font = Enum.Font.GothamBold
_0x8B50.TextSize = 18
_0x8B50.TextXAlignment = Enum.TextXAlignment.Left
_0x8B50.Text ="XGONGIVEITOYA"_0x8B50.Parent = _0x5861
local _0xDC24 = _0x8307.RenderStepped:Connect(function()
if _0x8B50 and _0x8B50.Parent then
local _0xBF3F = (tick() * 0.15) % 1
_0x8B50.TextColor3 = Color3.fromHSV(_0xBF3F, 1, 1)
end
end)
local _0xB157 = Instance.new("Frame")
_0xB157.Size = UDim2.new(1, 0, 0, 30)
_0xB157.Position = UDim2.new(0, 0, 0, 40)
_0xB157.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
_0xB157.BorderSizePixel = 0
_0xB157.Parent = _0x14EA
local _0x4E1A = {"Combat","Visuals","Misc"}
local _0xBDFF = {}
local _0x92CF = {}
for i, tabName in ipairs(_0x4E1A) do
local _0xBF6E = Instance.new("TextButton")
_0xBF6E.Name = tabName .."Tab"_0xBF6E.Size = UDim2.new(1/3, 0, 1, 0)
_0xBF6E.Position = UDim2.new((i-1)/3, 0, 0, 0)
_0xBF6E.BackgroundColor3 = tabName =="Combat"and Color3.fromRGB(0, 120, 255) or Color3.fromRGB(25, 25, 30)
_0xBF6E.TextColor3 = Color3.fromRGB(255, 255, 255)
_0xBF6E.Font = Enum.Font.Gotham
_0xBF6E.TextSize = 14
_0xBF6E.Text = tabName
_0xBF6E.AutoButtonColor = false
_0xBF6E.Parent = _0xB157
local _0x1502 = Instance.new("ScrollingFrame")
_0x1502.Name = tabName .."Content"_0x1502.Size = UDim2.new(1, -20, 1, -80)
_0x1502.Position = UDim2.new(0, 10, 0, 80)
_0x1502.BackgroundTransparency = 1
_0x1502.ScrollBarThickness = 4
_0x1502.Visible = tabName =="Combat"_0x1502.CanvasSize = UDim2.new(0, 0, 0, 0)
_0x1502.AutomaticCanvasSize = Enum.AutomaticSize.Y
_0x1502.Parent = _0x14EA
_0xBDFF[tabName] = _0x1502
_0xBF6E.MouseButton1Click:Connect(function()
for _, _0x3C78 in ipairs(_0x4E1A) do
local _0x9E9E = _0xB157:FindFirstChild(_0x3C78 .."Tab")
local _0x38B9 = _0xBDFF[_0x3C78]
if _0x9E9E and _0x38B9 then
_0x9E9E.BackgroundColor3 = _0x3C78 == tabName and Color3.fromRGB(0, 120, 255) or Color3.fromRGB(25, 25, 30)
_0x38B9.Visible = _0x3C78 == tabName
end
end
end)
end
local function _0x0B07(parent, key, text, callback)
local _0x757E = Instance.new("Frame")
_0x757E.Size = UDim2.new(1, 0, 0, 35)
_0x757E.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
_0x757E.Parent = parent
local _0x05B1 = Instance.new("UICorner")
_0x05B1.CornerRadius = UDim.new(0, 6)
_0x05B1.Parent = _0x757E
local _0xC9B4 = Instance.new("TextLabel")
_0xC9B4.Size = UDim2.new(0.7, 0, 1, 0)
_0xC9B4.Position = UDim2.new(0, 10, 0, 0)
_0xC9B4.BackgroundTransparency = 1
_0xC9B4.TextColor3 = Color3.fromRGB(255, 255, 255)
_0xC9B4.Font = Enum.Font.Gotham
_0xC9B4.TextSize = 14
_0xC9B4.TextXAlignment = Enum.TextXAlignment.Left
_0xC9B4.Text = text
_0xC9B4.Parent = _0x757E
local _0x6B22 = Instance.new("Frame")
_0x6B22.Size = UDim2.new(0, 60, 0, 20)
_0x6B22.Position = UDim2.new(1, -70, 0.5, -10)
_0x6B22.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
_0x6B22.Parent = _0x757E
local _0x4FF8 = Instance.new("UICorner")
_0x4FF8.CornerRadius = UDim.new(1, 0)
_0x4FF8.Parent = _0x6B22
local _0xBD0F = Instance.new("TextLabel")
_0xBD0F.Size = UDim2.new(1, 0, 1, 0)
_0xBD0F.BackgroundTransparency = 1
_0xBD0F.TextColor3 = Color3.fromRGB(255, 255, 255)
_0xBD0F.Font = Enum.Font.GothamBold
_0xBD0F.TextSize = 12
_0xBD0F.Text ="OFF"_0xBD0F.Parent = _0x6B22
local _0xF187 = false
local _0xBDF5 = {
set = function(s)
_0xF187 = s
_0xBD0F.Text = s and"ON"or"OFF"_0x6B22.BackgroundColor3 = s and Color3.fromRGB(50, 200, 50) or Color3.fromRGB(255, 50, 50)
end,
get = function() return _0xF187 end
}
_0x92CF[key] = _0xBDF5
_0x757E.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 then
callback(not _0xF187)
end
end)
return _0xBDF5
end
local function _0x591D(parent, text, callback)
local _0xBF6E = Instance.new("TextButton")
_0xBF6E.Size = UDim2.new(1, 0, 0, 35)
_0xBF6E.BackgroundColor3 = Color3.fromRGB(0, 120, 255)
_0xBF6E.TextColor3 = Color3.fromRGB(255, 255, 255)
_0xBF6E.Font = Enum.Font.GothamBold
_0xBF6E.TextSize = 14
_0xBF6E.Text = text
_0xBF6E.AutoButtonColor = false
_0xBF6E.Parent = parent
local _0xA88F = Instance.new("UICorner")
_0xA88F.CornerRadius = UDim.new(0, 6)
_0xA88F.Parent = _0xBF6E
_0xBF6E.MouseButton1Click:Connect(callback)
return _0xBF6E
end
local function _0x274A(parent, text, minVal, maxVal, defaultVal, callback)
local _0x16A7 = Instance.new("Frame")
_0x16A7.Size = UDim2.new(1, 0, 0, 55)
_0x16A7.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
_0x16A7.Parent = parent
Instance.new("UICorner", _0x16A7).CornerRadius = UDim.new(0, 6)
local _0xC9B4 = Instance.new("TextLabel")
_0xC9B4.Size = UDim2.new(1, -20, 0, 20)
_0xC9B4.Position = UDim2.new(0, 10, 0, 4)
_0xC9B4.BackgroundTransparency = 1
_0xC9B4.TextColor3 = Color3.fromRGB(255, 255, 255)
_0xC9B4.Font = Enum.Font.Gotham
_0xC9B4.TextSize = 13
_0xC9B4.TextXAlignment = Enum.TextXAlignment.Left
_0xC9B4.Text = text ..": ".. tostring(defaultVal)
_0xC9B4.Parent = _0x16A7
local _0x3AC6 = Instance.new("Frame")
_0x3AC6.Size = UDim2.new(1, -20, 0, 6)
_0x3AC6.Position = UDim2.new(0, 10, 0, 35)
_0x3AC6.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
_0x3AC6.BorderSizePixel = 0
_0x3AC6.Parent = _0x16A7
Instance.new("UICorner", _0x3AC6).CornerRadius = UDim.new(1, 0)
local _0x9579 = Instance.new("Frame")
_0x9579.Size = UDim2.new((defaultVal - minVal) / (maxVal - minVal), 0, 1, 0)
_0x9579.BackgroundColor3 = Color3.fromRGB(0, 120, 255)
_0x9579.BorderSizePixel = 0
_0x9579.Parent = _0x3AC6
Instance.new("UICorner", _0x9579).CornerRadius = UDim.new(1, 0)
local _0xAA9C = Instance.new("Frame")
_0xAA9C.Size = UDim2.new(0, 14, 0, 14)
_0xAA9C.Position = UDim2.new(_0x9579.Size.X.Scale, -7, 0.5, -7)
_0xAA9C.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_0xAA9C.BorderSizePixel = 0
_0xAA9C.Parent = _0x3AC6
Instance.new("UICorner", _0xAA9C).CornerRadius = UDim.new(1, 0)
local _0x327C = false
local function _0x6CF1(mx)
local _0x0FD2 = math.clamp((mx - _0x3AC6.AbsolutePosition.X) / _0x3AC6.AbsoluteSize.X, 0, 1)
local _0xC886 = minVal + (maxVal - minVal) * _0x0FD2
_0x9579.Size = UDim2.new(_0x0FD2, 0, 1, 0)
_0xAA9C.Position = UDim2.new(_0x0FD2, -7, 0.5, -7)
_0xC9B4.Text = text ..": ".. string.format("%.1f", _0xC886)
callback(_0xC886)
end
_0x3AC6.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 then
_0x327C = true
_0x6CF1(input.Position.X)
end
end)
_0x01E3.InputChanged:Connect(function(input)
if _0x327C and input.UserInputType == Enum.UserInputType.MouseMovement then
_0x6CF1(input.Position.X)
end
end)
_0x01E3.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 then
_0x327C = false
end
end)
return {
Holder = _0x16A7,
SetVisible = function(v) _0x16A7.Visible = v end
}
endlocal _0xC8DE = _0xBDFF["Combat"]
local _0x9321 = _0xBDFF["Visuals"]
local _0xD045 = _0xBDFF["Misc"]
for _, tab in ipairs({_0xC8DE, _0x9321, _0xD045}) do
local _0xCED7 = Instance.new("UIListLayout")
_0xCED7.Padding = UDim.new(0, 5)
_0xCED7.Parent = tab
end_0x0B07(_0xC8DE,"aimbot","Aimbot [F5]", function(want)
if want then StartAimbot() else StopAimbot() end
if _0x92CF.aimbot then _0x92CF.aimbot.set(want) end
end)
_0x0B07(_0x9321,"esp","ESP [F4]", function(want)
_0x8336 = want
if not want then _0x99B7:ClearAllChildren() end
if _0x92CF.esp then _0x92CF.esp.set(want) end
end)
_0x0B07(_0xD045,"bullet","Bullet Speed [F2]", function(want)
if want then EnableBulletSpeed() else DisableBulletSpeed() end
if _0x92CF.bullet then _0x92CF.bullet.set(want) end
end)
_0x0B07(_0xD045,"teamcheck","Team Check [F8]", function(want)
_0xBEC2 = want
if _0x92CF.teamcheck then _0x92CF.teamcheck.set(want) end
end)local _0x6053 = nil
_0x0B07(_0xD045,"spinbot","Spinbot [F6]", function(want)
_0xABE2 = want
if want then StartSpinbot() else StopSpinbot() end
if _0x92CF.spinbot then _0x92CF.spinbot.set(want) end
if _0x6053 then _0x6053.SetVisible(want) end
end)
_0x6053 = _0x274A(
_0xD045,"Spin Speed",
1, 200, _0x2C8D,
function(_0xC886) _0x2C8D = _0xC886 end
)
_0x6053.SetVisible(false)local _0x965A = nil
_0x0B07(_0xD045,"fly","Fly [F7]", function(want)
_0x8D76 = want
if want then StartFly() else StopFly() end
if _0x92CF.fly then _0x92CF.fly.set(want) end
if _0x965A then _0x965A.SetVisible(want) end
end)
_0x965A = _0x274A(
_0xD045,"Fly Speed",
5, 300, _0x28C8,
function(_0xC886) _0x28C8 = _0xC886 end
)
_0x965A.SetVisible(false)_0x591D(_0xD045,"Hide Menu [F1]", function()
_0x31FB = not _0x31FB
_0x14EA.Visible = _0x31FB
end)
_0x591D(_0xD045,"Unload Menu [F3]", function()
UnloadMenu()
end)_0x01E3.InputBegan:Connect(function(input, gameProcessed)
if gameProcessed then return end
if input.KeyCode == Enum.KeyCode.F1 then
_0x31FB = not _0x31FB
_0x14EA.Visible = _0x31FB
elseif input.KeyCode == Enum.KeyCode.F2 then
if _0x3855 then
DisableBulletSpeed()
if _0x92CF.bullet then _0x92CF.bullet.set(false) end
else
EnableBulletSpeed()
if _0x92CF.bullet then _0x92CF.bullet.set(true) end
end
elseif input.KeyCode == Enum.KeyCode.F3 then
UnloadMenu()
elseif input.KeyCode == Enum.KeyCode.F4 then
_0x8336 = not _0x8336
if not _0x8336 then _0x99B7:ClearAllChildren() end
if _0x92CF.esp then _0x92CF.esp.set(_0x8336) end
elseif input.KeyCode == Enum.KeyCode.F5 then
if _0x3C11 then StopAimbot() else StartAimbot() end
if _0x92CF.aimbot then _0x92CF.aimbot.set(_0x3C11) end
elseif input.KeyCode == Enum.KeyCode.F6 then
_0xABE2 = not _0xABE2
if _0xABE2 then StartSpinbot() else StopSpinbot() end
if _0x92CF.spinbot then _0x92CF.spinbot.set(_0xABE2) end
if _0x6053 then _0x6053.SetVisible(_0xABE2) end
elseif input.KeyCode == Enum.KeyCode.F7 then
_0x8D76 = not _0x8D76
if _0x8D76 then StartFly() else StopFly() end
if _0x92CF.fly then _0x92CF.fly.set(_0x8D76) end
if _0x965A then _0x965A.SetVisible(_0x8D76) end
elseif input.KeyCode == Enum.KeyCode.F8 then
_0xBEC2 = not _0xBEC2
if _0x92CF.teamcheck then _0x92CF.teamcheck.set(_0xBEC2) end
end
end)
print("[XGONGIVEITOYA] Loaded. F1=Menu F5=Aimbot F4=ESP F2=Bullets F6=Spinbot F7=Fly F8=TeamCheck F3=Unload")