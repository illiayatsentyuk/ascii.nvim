local utils = require("ascii.utils")

local M = {}

M.categories = {
	"coffee",
	"snacks",
}

utils.lazy_load(M, "ascii.food.", M.categories)

return M
