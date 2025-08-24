local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local ITEM_NAME = "Cheese"
local ITEM_PRICE = 6

local player = Players.LocalPlayer

local function autoPurchaseItems()
    local playerMoney = player.leaderstats.Coins.Value
    local maxPurchaseAmount = math.floor(playerMoney / ITEM_PRICE)
    
    if maxPurchaseAmount > 0 then
        local purchaseArgs = {
            [1] = ITEM_NAME,
            [2] = maxPurchaseAmount
        }
        
        pcall(function()
            ReplicatedStorage.RE.Items.Purchase:InvokeServer(unpack(purchaseArgs))
        end)
    end
end

local function buyProduct(adminName)
    pcall(function()
        ReplicatedStorage.RE.BuyProductWithOtherCurrency:InvokeServer(
            "FloorTickets", 
            1611848842, 
            {["Name"] = adminName}
        )
    end)
end

local function setupMoneyWatch()
    local coins = player.leaderstats.Coins
    coins.Changed:Connect(function(newValue)
        autoPurchaseItems()
    end)
end

setupMoneyWatch()
autoPurchaseItems()

for i = 1, 50 do
    local adminName = "Admin" .. i
    coroutine.wrap(function()
        buyProduct(adminName)
    end)()
end
