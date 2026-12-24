--!strict
local Economy = require("../src/Economy")

return {
	["income multiplies mutation, level and pass"] = function()
		assert(Economy.income(10, 2, 1, 0.25, 1) == 20)
		assert(Economy.income(10, 1, 3, 0.25, 2) == 30)
	end,

	["level below 1 is treated as 1"] = function()
		assert(Economy.income(10, 1, 0, 0.25, 1) == 10)
	end,

	["sell value is floored and never negative"] = function()
		assert(Economy.sellValue(1.5, 3) == 4)
		assert(Economy.sellValue(-5, 30) == 0)
	end,

	["format keeps small numbers whole"] = function()
		assert(Economy.format(0) == "0")
		assert(Economy.format(999.9) == "999")
	end,

	["format abbreviates with trimmed decimals"] = function()
		assert(Economy.format(1000) == "1K", Economy.format(1000))
		assert(Economy.format(1234) == "1.23K", Economy.format(1234))
		assert(Economy.format(5600000) == "5.6M", Economy.format(5600000))
		assert(Economy.format(-2500) == "-2.5K", Economy.format(-2500))
	end,

	["format survives nan"] = function()
		assert(Economy.format(0 / 0) == "0")
	end,

	["format does not lose a cent to float rounding"] = function()
		assert(Economy.format(1150) == "1.15K", Economy.format(1150))
		assert(Economy.format(999999) == "999.99K", Economy.format(999999))
	end,
}
