-- Главный серверный скрипт
print("=== CLICKER GAME STARTING ===")

-- Загружаем все необходимые модули
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

-- Ждем немного, чтобы все сервисы загрузились
wait(1)

-- Запускаем создание моделей
local modelCreator = require(script.Parent.Parent.ReplicatedStorage.ModelCreator)
modelCreator()
print("✓ Models created")

-- Запускаем построение карты
local mapBuilder = require(script.Parent.MapBuilder)
mapBuilder()
print("✓ Map built")

-- Запускаем систему отображения моделей
local modelDisplay = require(script.Parent.ModelDisplay)
modelDisplay()
print("✓ Model display system ready")

-- Запускаем спавнер игроков
local playerSpawner = require(script.Parent.PlayerSpawner)
playerSpawner()
print("✓ Player spawner ready")

-- Запускаем основной сервер кликера
local clickerServer = require(script.Parent.ClickerServer)
clickerServer()
print("✓ Clicker server ready")

-- Запускаем тестовый скрипт
local testScript = require(script.Parent.TestScript)
testScript()
print("✓ Test script ready")

-- Запускаем скрипт принудительного баланса
local forceBalance = require(script.Parent.ForceBalance)
forceBalance()
print("✓ Force balance script ready")

-- Запускаем отладочные команды
local debugCommands = require(script.Parent.DebugCommands)
debugCommands()
print("✓ Debug commands ready")

-- Запускаем скрипт начального баланса
local initialBalance = require(script.Parent.InitialBalance)
initialBalance()
print("✓ Initial balance script ready")

print("=== CLICKER GAME FULLY LOADED ===")
