local utils = require("ascii.utils")

local M = {}

M.categories = {
	"rockets",
	"ufos",
	"astronauts",
}

utils.lazy_load(M, "ascii.space.", M.categories)

return M
