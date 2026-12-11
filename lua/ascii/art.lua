local utils = require("ascii.utils")
local M = {}

M.categories = {
	"animals",
	"text",
	"misc",
	"gaming",
	"planets",
	"movies",
	"computers",
	"cartoons",
	"space",
	"nature",
	"food",
	"japan",
	"vibes",
}

utils.lazy_load(M, "ascii.", M.categories)

return M
