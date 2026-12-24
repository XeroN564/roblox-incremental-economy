--!strict
-- Economy - income, sell value and number formatting.

local Economy = {}

--- Money per second for one hero.
function Economy.income(
	base: number,
	mutationMult: number,
	level: number,
	levelStep: number,
	passMult: number
): number
	local lvl = math.max(1, math.floor(level))
	return base * mutationMult * (1 + (lvl - 1) * levelStep) * passMult
end

function Economy.sellValue(incomePerSecond: number, seconds: number): number
	return math.max(0, math.floor(incomePerSecond * seconds))
end

local SUFFIXES = { "K", "M", "B", "T", "Qa", "Qi", "Sx", "Sp", "Oc", "No" }

--- 999 -> "999", 1234 -> "1.23K", 5600000 -> "5.6M".
function Economy.format(n: number): string
	if n ~= n then
		return "0"
	end
	local sign = if n < 0 then "-" else ""
	n = math.abs(n)
	if n < 1000 then
		return sign .. tostring(math.floor(n))
	end
	local i = 0
	while n >= 1000 and i < #SUFFIXES do
		n /= 1000
		i += 1
	end
	-- The epsilon keeps 1150 at 1.15K: 1.15 * 100 is 114.99999999999999 in floats.
	local text = string.format("%.2f", math.floor(n * 100 + 1e-6) / 100)
	text = text:gsub("%.?0+$", "")
	return sign .. text .. SUFFIXES[i]
end

return Economy
