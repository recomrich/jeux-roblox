local ReplicatedStorage = game:GetService("ReplicatedStorage")
local remotes = ReplicatedStorage:WaitForChild("Remotes")

local getShopRemote = remotes:WaitForChild("GetShop")

local ok, shop = pcall(function()
	return getShopRemote:InvokeServer()
end)

if ok and type(shop) == "table" then
	print("[ClientBootstrap] Shop chargé:", #((shop.Gamepasses) or {}), "gamepasses /", #((shop.DevProducts) or {}), "dev products")
else
	warn("[ClientBootstrap] Impossible de charger le shop")
end
