-- Build-Hook: der Go-Server muss zum Lua-Teil passen. Nach Install/Update
-- (:packupdate) wird er neu gebaut - sonst laeuft eine veraltete Binary und
-- stirbt mit "invalid config JSON" (so passiert beim Breaking Release 1724c38).
-- Muss VOR vim.pack.add() stehen, damit auch die Erst-Installation greift.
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

-- Exit-Race umgehen (upstream-Bug): der Plugin-Start laedt den Go-Daemon per
-- vim.defer_fn + jobstart nach. Beendet man nvim in dem Fenster (headless mit
-- '-c qa', Skripte, CI), koennen sich Prozess-Erzeugung und Shutdown in die
-- Quere kommen -> nvim faehrt nie hoch. In headless-Modus den Daemon daher
-- erst gar nicht starten; interaktive Nutzung bleibt unveraendert.
if vim.tbl_contains(vim.v.argv, "--headless") then
	return
end

require("cursortab").setup({
	enabled = true,
	log_level = "info",
	contribute_data = false,

	provider = {
		type = "zeta-2.1",
		-- omlx laeuft lokal auf dem Mac. Anderer Host/Port: export OMLX_URL
		-- in ~/.zshenv.
		url = os.getenv("OMLX_URL") or "http://127.0.0.1:8000",
		-- Nur der VAR-NAME steht hier - den Wert holt das Plugin per getenv
		-- aus der Shell. Der Key gehoert NIE in dieses Repo (Stream!).
		api_key_env = "OMLX_API_KEY",
		-- Muss exakt dem Modellnamen entsprechen, den omlx anbietet.
		model = "zeta-2.1-oQ8e",

		temperature = 0.0,
		max_tokens = 512,
		completion_timeout = 5000,
	},

	keymaps = {
		accept = "<Tab>",
		partial_accept = "<S-Tab>",
		-- Kein Einzel-Trigger: Vorschlaege kommen automatisch (behavior unten).
		trigger = false,
	},

	behavior = {
		-- Vorschlag nach 100ms Tipp-Pause.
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

-- Boot-Default AN: Vorschlaege sind ab Start aktiv.
-- Der Schalter lebt Lua-seitig im Plugin (race-frei, auch wenn der
-- Daemon-Prozess noch hochfaehrt). pcall, weil das Modul je nach
-- Plugin-Version fehlen kann. Ein Umschalt-Keymap gibt es derzeit nicht.
pcall(function()
	require("cursortab.daemon").set_enabled(true)
end)
