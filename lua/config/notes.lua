local coms = vim.api.nvim_create_user_command
coms(
	'NewNote',
	function()
		-- Vraag om de naam van de note
		local note_name = vim.fn.input("Note naam: ")

		-- Vraag om de subdirectory (optioneel)
		local sub_dir = vim.fn.input("Subdirectory (leeg laten voor hoofdmap): ")

		-- Stel het pad naar de notes directory in
		local note_dir = vim.fn.expand("$HOME") .. "/notes"
		if sub_dir ~= "" then
			note_dir = note_dir .. "/" .. sub_dir
		end

		local note_type = "md" -- Change this to your desired file type

		-- Maak de notes directory aan als deze niet bestaat
		if not vim.fn.isdirectory(note_dir) then
			vim.fn.mkdir(note_dir, "p")
		end

		-- Maak het note bestand aan
		local note_file = note_dir .. "/" .. note_name .. "." .. note_type
		vim.cmd("edit " .. note_file)

		-- Voeg een template of header toe indien nodig
		vim.api.nvim_buf_set_lines(0, 0, 0, false, {
			"# " .. note_name,
			"",
			"## Tags",
			"- "
		})
	end,
	{}
)

vim.api.nvim_set_keymap('n', '<leader>nn', ':NewNote<CR>', { noremap = true, silent = false })


