local utils = require("ascii.utils")

local M = {}

M.categories = {
	"places",
	"nature",
	"culture",
	"samurai",
	"food",
	"text",
	"big",
}

utils.lazy_load(M, "ascii.japan.", M.categories)

return M
