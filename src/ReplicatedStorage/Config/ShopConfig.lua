local ShopConfig = {}

ShopConfig.Gamepasses = {
	{
		id = 0,
		key = "auto_merge",
		name = "Auto Merge",
		description = "Fusion automatique des unités identiques",
		benefit = "confort",
	},
	{
		id = 0,
		key = "vip",
		name = "VIP",
		description = "+25% or passif et badge VIP",
		benefit = "boost",
	},
}

ShopConfig.DevProducts = {
	{
		id = 0,
		key = "starter_pack",
		name = "Starter Pack",
		description = "Gros boost de départ",
		gold = 750,
	},
	{
		id = 0,
		key = "revive_run",
		name = "Continue",
		description = "Relance une run après échec",
		gold = 0,
	},
}

return ShopConfig
