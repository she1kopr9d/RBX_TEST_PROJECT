local Workspace = game:GetService("Workspace")

print("=== TEST SCRIPT RUNNING ===")

-- Создаем простую тестовую платформу
local testPart = Instance.new("Part")
testPart.Name = "TestPlatform"
testPart.Size = Vector3.new(20, 1, 20)
testPart.Position = Vector3.new(0, 1, 0) -- Подняли выше земли
testPart.BrickColor = BrickColor.new("Bright red")
testPart.Material = Enum.Material.Plastic
testPart.Anchored = true
testPart.CanCollide = true
testPart.Parent = Workspace

-- Создаем текст на платформе
local billboardGui = Instance.new("BillboardGui")
billboardGui.Name = "TestBillboard"
billboardGui.Size = UDim2.new(0, 200, 0, 50)
billboardGui.StudsOffset = Vector3.new(0, 5, 0)
billboardGui.Adornee = testPart
billboardGui.Parent = testPart

local textLabel = Instance.new("TextLabel")
textLabel.Name = "TestText"
textLabel.Size = UDim2.new(1, 0, 1, 0)
textLabel.BackgroundTransparency = 1
textLabel.Text = "КЛИКЕР РАБОТАЕТ!"
textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
textLabel.TextScaled = true
textLabel.Font = Enum.Font.GothamBold
textLabel.Parent = billboardGui

-- Создаем простую кнопку
local button = Instance.new("Part")
button.Name = "TestButton"
button.Size = Vector3.new(5, 1, 5)
button.Position = Vector3.new(0, 3, 0) -- Подняли выше
button.BrickColor = BrickColor.new("Bright blue")
button.Material = Enum.Material.Neon
button.Anchored = true
button.CanCollide = true
button.Parent = Workspace

-- Добавляем текст на кнопку
local buttonGui = Instance.new("BillboardGui")
buttonGui.Name = "ButtonBillboard"
buttonGui.Size = UDim2.new(0, 100, 0, 30)
buttonGui.StudsOffset = Vector3.new(0, 2, 0)
buttonGui.Adornee = button
buttonGui.Parent = button

local buttonText = Instance.new("TextLabel")
buttonText.Name = "ButtonText"
buttonText.Size = UDim2.new(1, 0, 1, 0)
buttonText.BackgroundTransparency = 1
buttonText.Text = "КЛИК!"
buttonText.TextColor3 = Color3.fromRGB(255, 255, 255)
buttonText.TextScaled = true
buttonText.Font = Enum.Font.GothamBold
buttonText.Parent = buttonGui

print("✓ Test elements created")
print("=== TEST SCRIPT COMPLETE ===")

-- Возвращаем функцию для require
return function()
	print("TestScript module loaded")
end
