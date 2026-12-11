local utils = require("ascii.utils")

local M = {}

M.categories = {
	"lofi",
	"retro",
	"cozy",
	"text",
}

utils.lazy_load(M, "ascii.vibes.", M.categories)

return M
