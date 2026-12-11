local utils = require("ascii.utils")

local art = require("ascii.art")

local M = {
	art = art,
}

-- Simple setup function for lazy.nvim
M.setup = function()
	return M
end

-- shallow print of key names
M.print_category = function()
	local categories = {}

	for _, v in pairs(M.art) do
		for k, _ in pairs(v) do
			table.insert(categories, k)
		end
	end

	utils.DeepPrint(categories)
end

M.print_subcategory = function(category, subcategory)
	print("Category: ", category)

	local print_art = M.art[category][subcategory]

	utils.DeepPrint(print_art)
end

M.preview = function()
	require("ascii.ui").open()
end

M.get_random = function(category, subcategory)
	math.randomseed(os.time())

	if not M.art[category] then
		M.art[category] = require("ascii." .. category)
	end

	if not M.art[category][subcategory] then
		local _ = M.art[category][subcategory]
	end

	local pieces = M.art[category][subcategory]
	if not pieces then
		return nil
	end

	local keys = {}
	for k, _ in pairs(pieces) do
		table.insert(keys, k)
	end

	if #keys == 0 then
		return nil
	end

	local random_key = math.random(1, #keys)
	local actual_key = keys[random_key]

	local piece = pieces[actual_key]

	return piece
end

M.get_random_global = function()
	math.randomseed(os.time() + math.random(1, 1000))

	local category_name = M.art.categories[math.random(1, #M.art.categories)]

	if not M.art[category_name] then
		M.art[category_name] = require("ascii." .. category_name)
	end

	local category_module = M.art[category_name]
	local subcategory_name = category_module.categories[math.random(1, #category_module.categories)]

	local art = M.get_random(category_name, subcategory_name)

	return art
end

local seeded = false

-- picks a random piece from a random subcategory of `category_name`
local pick_from_category = function(category_name)
	local category_module = M.art[category_name]
	if not category_module or not category_module.categories or #category_module.categories == 0 then
		return nil
	end

	local subcategory_name = category_module.categories[math.random(1, #category_module.categories)]
	local pieces = category_module[subcategory_name]
	if not pieces or vim.tbl_isempty(pieces) then
		return nil
	end

	return pieces[utils.get_random_key(pieces)]
end

-- Random art where `favorite` category shows up with probability `ratio`
-- (default: "japan" in ~7 of 10 picks); otherwise any other category.
---@param opts? { favorite?: string, ratio?: number }
M.get_random_weighted = function(opts)
	opts = opts or {}
	local favorite = opts.favorite or "japan"
	local ratio = opts.ratio or 0.7

	if not seeded then
		math.randomseed(vim.uv.hrtime())
		seeded = true
	end

	local category_name
	if math.random() < ratio then
		category_name = favorite
	else
		local others = vim.tbl_filter(function(c)
			return c ~= favorite
		end, M.art.categories)
		category_name = others[math.random(1, #others)]
	end

	return pick_from_category(category_name) or pick_from_category(favorite)
end

return M
