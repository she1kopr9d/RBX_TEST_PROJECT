-- Главный клиентский скрипт
print("=== CLICKER CLIENT STARTING ===")

-- Ждем немного, чтобы все сервисы загрузились
wait(1)

-- Загружаем клиент кликера
local clickerClient = require(script.Parent.ClickerClient)
print("✓ Clicker client loaded")

print("=== CLICKER CLIENT READY ===")
