local M = {}
--------------------------------------------------------------------------------

---@param userConfig? Para.config
M.setup = function(userConfig)
	require("para.config").setup(userConfig)

	vim.api.nvim_create_user_command(
		"ParaNewProject",
		function() require("para.notes").new_note("projects") end,
		{}
	)

	vim.api.nvim_create_user_command(
		"ParaNewArea",
		function() require("para.notes").new_note("areas") end,
		{}
	)

	vim.api.nvim_create_user_command(
		"ParaNewResource",
		function() require("para.notes").new_note("resources") end,
		{}
	)
end

--------------------------------------------------------------------------------
return M
