local ClickerData = {}

-- Структура данных игрока
function ClickerData.createPlayerData()
	return {
		money = 100, -- Начальные деньги
		clickPower = 1,
		ownedModels = {},
		totalIncome = 0
	}
end

-- Функции для работы с данными
function ClickerData.addMoney(playerData, amount)
	playerData.money = playerData.money + amount
end

function ClickerData.removeMoney(playerData, amount)
	if playerData.money >= amount then
		playerData.money = playerData.money - amount
		return true
	end
	return false
end

function ClickerData.addModel(playerData, modelName, count)
	playerData.ownedModels[modelName] = (playerData.ownedModels[modelName] or 0) + count
end

function ClickerData.calculateIncome(playerData, models)
	local totalIncome = 0
	for modelName, count in pairs(playerData.ownedModels) do
		for _, model in pairs(models) do
			if model.model == modelName then
				totalIncome = totalIncome + (model.income * count)
				break
			end
		end
	end
	playerData.totalIncome = totalIncome
	return totalIncome
end

return ClickerData
