-- Build hook: the Go server must match the Lua side. It is rebuilt after
-- install/update (:packupdate) - otherwise a stale binary keeps running and
-- dies with "invalid config JSON" (happened with breaking release 1724c38).
-- Must come BEFORE vim.pack.add() so the first install triggers it too.
vim.api.nvim_create_autocmd("PackChanged", {
	group = vim.api.nvim_create_augroup("cursortab_build", { clear = true }),
	desc = "cursortab: Go-Server nach Install/Update neu bauen",
	callback = function(ev)
		local data = ev.data
		if data.spec.name ~= "cursortab.nvim" or (data.kind ~= "install" and data.kind ~= "update") then
			return
		end
		vim.notify("cursortab: baue Server (go build) ...")
		vim.system({ "go", "build" }, { cwd = data.path .. "/server" }, function(res)
			vim.schedule(function()
				if res.code == 0 then
					vim.notify("cursortab: Server gebaut - :CursortabRestart laedt ihn")
				else
					vim.notify("cursortab: go build fehlgeschlagen:\n" .. (res.stderr or ""), vim.log.levels.ERROR)
				end
			end)
		end)
	end,
})

vim.pack.add({
	{
		src = "https://github.com/cursortab/cursortab.nvim",
	},
})

-- Work around an exit race (upstream bug): the plugin starts the Go daemon
-- later via vim.defer_fn + jobstart. If nvim quits within that window
-- (headless with '-c qa', scripts, CI), process spawn and shutdown can
-- collide -> nvim never exits. So in headless mode the daemon is not started
-- at all; interactive use is unchanged.
if vim.tbl_contains(vim.v.argv, "--headless") then
	return
end

require("cursortab").setup({
	enabled = true,
	log_level = "info",
	contribute_data = false,

	provider = {
		type = "zeta-2.1",
		-- omlx runs locally on the Mac. Different host/port: export OMLX_URL
		-- in ~/.zshenv.
		url = os.getenv("OMLX_URL") or "http://127.0.0.1:8000",
		-- Only the VARIABLE NAME lives here - the plugin reads the value from
		-- the shell via getenv. The key NEVER goes into this repo (stream!).
		api_key_env = "OMLX_API_KEY",
		-- Must match the model name omlx serves exactly.
		model = "zeta-2.1-oQ8e",

		temperature = 0.0,
		max_tokens = 512,
		completion_timeout = 5000,
	},

	keymaps = {
		accept = "<Tab>",
		partial_accept = "<S-Tab>",
		-- No manual trigger: suggestions appear automatically (see behavior below).
		trigger = false,
	},

	behavior = {
		-- Suggest after a 100ms typing pause.
		idle_completion_delay = 100,
		text_change_debounce = 100,
		max_visible_lines = 12,

		enabled_modes = {
			"insert",
			"normal",
		},

		cursor_prediction = {
			enabled = true,
			auto_advance = true,
			proximity_threshold = 2,
		},

		ignore_filetypes = {
			"",
			"terminal",
		},

		ignore_gitignored = true,
	},

	ui = {
		completions = {
			addition_style = "dimmed",
			fg_opacity = 0.6,
		},

		jump = {
			symbol = "",
			text = " TAB ",
			show_distance = true,
		},
	},

	blink = {
		enabled = false,
		ghost_text = true,
	},
})

-- Boot default ON: suggestions are active from startup.
-- The switch lives on the plugin's Lua side (race-free, even while the
-- daemon process is still starting). pcall because the module may be
-- missing depending on the plugin version. There is no toggle keymap yet.
pcall(function()
	require("cursortab.daemon").set_enabled(true)
end)
