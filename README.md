# roblox-incremental-economy

Income, sell value and short number formatting (`1.23K`, `5.6M`) for tycoon and simulator games.

Taken from my Roblox game *Steal a Hero Girl*.

## Usage

```lua
local Economy = require(path.to.Economy)

-- base, mutation multiplier, level, bonus per level, game pass multiplier
local perSecond = Economy.income(10, 2, 3, 0.25, 1) -- 30
local price = Economy.sellValue(perSecond, 60) -- 1800
label.Text = Economy.format(1234) -- "1.23K"
```

## Test

Runs without Roblox Studio, using [Lune](https://github.com/lune-org/lune):

```bash
aftman install
lune run test
```
