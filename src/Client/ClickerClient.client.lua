local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local Models = require(ReplicatedStorage.Models)
local ClickerData = require(ReplicatedStorage.ClickerData)

local RemoteEvents = ReplicatedStorage:WaitForChild("RemoteEvents")
local ClickEvent = RemoteEvents:WaitForChild("ClickEvent")
local BuyModelEvent = RemoteEvents:WaitForChild("BuyModelEvent")
local UpdateDataEvent = RemoteEvents:WaitForChild("UpdateDataEvent")

-- Данные игрока
local playerData = ClickerData.createPlayerData()

-- Запрашиваем данные с сервера при загрузке
spawn(function()
	wait(2) -- Ждем немного для загрузки
	print("Requesting data from server...")
	-- Отправляем пустой запрос для получения данных
	ClickEvent:FireServer()
end)

-- Создаем GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "ClickerGUI"
screenGui.Parent = playerGui

-- Основной фрейм
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 400, 0, 600)
mainFrame.Position = UDim2.new(0.5, -200, 0.5, -300)
mainFrame.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
mainFrame.BorderSizePixel = 0
mainFrame.Parent = screenGui

-- Скругленные углы
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = mainFrame

-- Заголовок
local titleLabel = Instance.new("TextLabel")
titleLabel.Name = "TitleLabel"
titleLabel.Size = UDim2.new(0.8, 0, 0, 50)
titleLabel.Position = UDim2.new(0, 0, 0, 0)
titleLabel.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
titleLabel.Text = "КЛИКЕР"
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.TextScaled = true
titleLabel.Font = Enum.Font.GothamBold
titleLabel.Parent = mainFrame

local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0, 10)
titleCorner.Parent = titleLabel

-- Кнопка закрытия
local closeMainButton = Instance.new("TextButton")
closeMainButton.Name = "CloseMainButton"
closeMainButton.Size = UDim2.new(0.2, 0, 0, 50)
closeMainButton.Position = UDim2.new(0.8, 0, 0, 0)
closeMainButton.BackgroundColor3 = Color3.fromRGB(255, 100, 100)
closeMainButton.Text = "X"
closeMainButton.TextColor3 = Color3.fromRGB(255, 255, 255)
closeMainButton.TextScaled = true
closeMainButton.Font = Enum.Font.GothamBold
closeMainButton.Parent = mainFrame

local closeMainCorner = Instance.new("UICorner")
closeMainCorner.CornerRadius = UDim.new(0, 10)
closeMainCorner.Parent = closeMainButton

-- Кнопка клика
local clickButton = Instance.new("TextButton")
clickButton.Name = "ClickButton"
clickButton.Size = UDim2.new(0, 200, 0, 200)
clickButton.Position = UDim2.new(0.5, -100, 0.2, 0)
clickButton.BackgroundColor3 = Color3.fromRGB(100, 150, 255)
clickButton.Text = "КЛИК!"
clickButton.TextColor3 = Color3.fromRGB(255, 255, 255)
clickButton.TextScaled = true
clickButton.Font = Enum.Font.GothamBold
clickButton.Parent = mainFrame

local clickCorner = Instance.new("UICorner")
clickCorner.CornerRadius = UDim.new(0, 20)
clickCorner.Parent = clickButton

-- Информация о деньгах
local moneyLabel = Instance.new("TextLabel")
moneyLabel.Name = "MoneyLabel"
moneyLabel.Size = UDim2.new(1, -20, 0, 30)
moneyLabel.Position = UDim2.new(0, 10, 0.55, 0)
moneyLabel.BackgroundTransparency = 1
moneyLabel.Text = "Деньги: $0"
moneyLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
moneyLabel.TextScaled = true
moneyLabel.Font = Enum.Font.Gotham
moneyLabel.Parent = mainFrame

-- Информация о доходе
local incomeLabel = Instance.new("TextLabel")
incomeLabel.Name = "IncomeLabel"
incomeLabel.Size = UDim2.new(1, -20, 0, 30)
incomeLabel.Position = UDim2.new(0, 10, 0.6, 0)
incomeLabel.BackgroundTransparency = 1
incomeLabel.Text = "Доход/сек: $0"
incomeLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
incomeLabel.TextScaled = true
incomeLabel.Font = Enum.Font.Gotham
incomeLabel.Parent = mainFrame

-- Кнопка магазина
local shopButton = Instance.new("TextButton")
shopButton.Name = "ShopButton"
shopButton.Size = UDim2.new(0, 150, 0, 40)
shopButton.Position = UDim2.new(0.5, -75, 0.7, 0)
shopButton.BackgroundColor3 = Color3.fromRGB(255, 100, 100)
shopButton.Text = "МАГАЗИН"
shopButton.TextColor3 = Color3.fromRGB(255, 255, 255)
shopButton.TextScaled = true
shopButton.Font = Enum.Font.GothamBold
shopButton.Parent = mainFrame

local shopCorner = Instance.new("UICorner")
shopCorner.CornerRadius = UDim.new(0, 10)
shopCorner.Parent = shopButton

-- Кнопка скрыть/показа интерфейс
local toggleButton = Instance.new("TextButton")
toggleButton.Name = "ToggleButton"
toggleButton.Size = UDim2.new(0, 150, 0, 40)
toggleButton.Position = UDim2.new(0.5, -75, 0.8, 0)
toggleButton.BackgroundColor3 = Color3.fromRGB(100, 100, 255)
toggleButton.Text = "СКРЫТЬ"
toggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleButton.TextScaled = true
toggleButton.Font = Enum.Font.GothamBold
toggleButton.Parent = mainFrame

local toggleCorner = Instance.new("UICorner")
toggleCorner.CornerRadius = UDim.new(0, 10)
toggleCorner.Parent = toggleButton

-- Магазин (изначально скрыт)
local shopFrame = Instance.new("Frame")
shopFrame.Name = "ShopFrame"
shopFrame.Size = UDim2.new(0, 350, 0, 500)
shopFrame.Position = UDim2.new(0.5, -175, 0.5, -250)
shopFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
shopFrame.BorderSizePixel = 0
shopFrame.Visible = false
shopFrame.Parent = screenGui

local shopCorner2 = Instance.new("UICorner")
shopCorner2.CornerRadius = UDim.new(0, 10)
shopCorner2.Parent = shopFrame

-- Заголовок магазина
local shopTitle = Instance.new("TextLabel")
shopTitle.Name = "ShopTitle"
shopTitle.Size = UDim2.new(1, 0, 0, 50)
shopTitle.Position = UDim2.new(0, 0, 0, 0)
shopTitle.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
shopTitle.Text = "МАГАЗИН"
shopTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
shopTitle.TextScaled = true
shopTitle.Font = Enum.Font.GothamBold
shopTitle.Parent = shopFrame

local shopTitleCorner = Instance.new("UICorner")
shopTitleCorner.CornerRadius = UDim.new(0, 10)
shopTitleCorner.Parent = shopTitle

-- Кнопка закрытия магазина
local closeButton = Instance.new("TextButton")
closeButton.Name = "CloseButton"
closeButton.Size = UDim2.new(0, 30, 0, 30)
closeButton.Position = UDim2.new(1, -35, 0, 10)
closeButton.BackgroundColor3 = Color3.fromRGB(255, 100, 100)
closeButton.Text = "X"
closeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
closeButton.TextScaled = true
closeButton.Font = Enum.Font.GothamBold
closeButton.Parent = shopFrame

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 5)
closeCorner.Parent = closeButton

-- Список товаров
local shopList = Instance.new("ScrollingFrame")
shopList.Name = "ShopList"
shopList.Size = UDim2.new(1, -20, 1, -70)
shopList.Position = UDim2.new(0, 10, 0, 60)
shopList.BackgroundTransparency = 1
shopList.ScrollBarThickness = 6
shopList.Parent = shopFrame

local listLayout = Instance.new("UIListLayout")
listLayout.Padding = UDim.new(0, 10)
listLayout.Parent = shopList

-- Функция создания элемента магазина
local function createShopItem(modelData)
	local itemFrame = Instance.new("Frame")
	itemFrame.Name = modelData.model .. "Item"
	itemFrame.Size = UDim2.new(1, 0, 0, 80)
	itemFrame.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
	itemFrame.Parent = shopList
	
	local itemCorner = Instance.new("UICorner")
	itemCorner.CornerRadius = UDim.new(0, 8)
	itemCorner.Parent = itemFrame
	
	local nameLabel = Instance.new("TextLabel")
	nameLabel.Name = "NameLabel"
	nameLabel.Size = UDim2.new(0.7, 0, 0.5, 0)
	nameLabel.Position = UDim2.new(0, 10, 0, 0)
	nameLabel.BackgroundTransparency = 1
	nameLabel.Text = modelData.name
	nameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	nameLabel.TextScaled = true
	nameLabel.Font = Enum.Font.GothamBold
	nameLabel.Parent = itemFrame
	
	local priceLabel = Instance.new("TextLabel")
	priceLabel.Name = "PriceLabel"
	priceLabel.Size = UDim2.new(0.7, 0, 0.5, 0)
	priceLabel.Position = UDim2.new(0, 10, 0.5, 0)
	priceLabel.BackgroundTransparency = 1
	priceLabel.Text = "Цена: $" .. modelData.price .. " | Доход: $" .. modelData.income .. "/сек"
	priceLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
	priceLabel.TextScaled = true
	priceLabel.Font = Enum.Font.Gotham
	priceLabel.Parent = itemFrame
	
	local buyButton = Instance.new("TextButton")
	buyButton.Name = "BuyButton"
	buyButton.Size = UDim2.new(0.25, 0, 0.6, 0)
	buyButton.Position = UDim2.new(0.75, 0, 0.2, 0)
	buyButton.BackgroundColor3 = Color3.fromRGB(100, 255, 100)
	buyButton.Text = "КУПИТЬ"
	buyButton.TextColor3 = Color3.fromRGB(255, 255, 255)
	buyButton.TextScaled = true
	buyButton.Font = Enum.Font.GothamBold
	buyButton.Parent = itemFrame
	
	local buyCorner = Instance.new("UICorner")
	buyCorner.CornerRadius = UDim.new(0, 5)
	buyCorner.Parent = buyButton
	
	-- Обработчик покупки
	buyButton.MouseButton1Click:Connect(function()
		BuyModelEvent:FireServer(modelData.model)
	end)
	
	return itemFrame
end

-- Создаем элементы магазина
for _, modelData in pairs(Models.CLICKER_MODELS) do
	createShopItem(modelData)
end

-- Обработчики событий
clickButton.MouseButton1Click:Connect(function()
	ClickEvent:FireServer()
	
	-- Анимация клика
	local originalSize = clickButton.Size
	local tween = TweenService:Create(clickButton, TweenInfo.new(0.1), {Size = UDim2.new(0, 180, 0, 180)})
	tween:Play()
	
	tween.Completed:Connect(function()
		TweenService:Create(clickButton, TweenInfo.new(0.1), {Size = originalSize}):Play()
	end)
end)

shopButton.MouseButton1Click:Connect(function()
	shopFrame.Visible = true
end)

closeButton.MouseButton1Click:Connect(function()
	shopFrame.Visible = false
end)

-- Обработчик кнопки закрытия главного интерфейса
closeMainButton.MouseButton1Click:Connect(function()
	mainFrame.Visible = false
end)

-- Обработчик кнопки скрыть/показа интерфейс
local isInterfaceVisible = true
toggleButton.MouseButton1Click:Connect(function()
	isInterfaceVisible = not isInterfaceVisible
	mainFrame.Visible = isInterfaceVisible
	
	if isInterfaceVisible then
		toggleButton.Text = "СКРЫТЬ"
	else
		toggleButton.Text = "ПОКАЗАТЬ"
	end
end)

-- Обработчик клавиши F для показа/скрытия интерфейса
UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if not gameProcessed and input.KeyCode == Enum.KeyCode.F then
		isInterfaceVisible = not isInterfaceVisible
		mainFrame.Visible = isInterfaceVisible
		
		if isInterfaceVisible then
			toggleButton.Text = "СКРЫТЬ"
		else
			toggleButton.Text = "ПОКАЗАТЬ"
		end
	end
end)

-- Обновление данных от сервера
UpdateDataEvent.OnClientEvent:Connect(function(data)
	playerData = data
	print("Received data from server: $" .. playerData.money)
	
	-- Обновляем интерфейс
	moneyLabel.Text = "Деньги: $" .. playerData.money
	incomeLabel.Text = "Доход/сек: $" .. playerData.totalIncome
end)

print("Clicker Client started!")

-- Возвращаем функцию для require
return function()
	print("ClickerClient module loaded")
end
