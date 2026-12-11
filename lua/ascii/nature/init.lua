local utils = require("ascii.utils")

local M = {}

M.categories = {
	"trees",
	"mountains",
	"ocean",
	"sky",
	"flowers",
	"camping",
}

utils.lazy_load(M, "ascii.nature.", M.categories)

return M
