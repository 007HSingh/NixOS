return {
	"mfussenegger/nvim-jdtls",
	ft = "java",
	dependencies = { "mfussenegger/nvim-dap" },
	config = function()
		local java_debug_dir = vim.env.JAVA_DEBUG_DIR
		local lombok_jar = vim.env.LOMBOK_JAR

		if not lombok_jar or lombok_jar == "" then
			vim.notify("jdtls: LOMBOK_JAR not set — Lombok annotations will not resolve", vim.log.levels.WARN)
		end
		if not java_debug_dir or java_debug_dir == "" then
			vim.notify("jdtls: JAVA_DEBUG_DIR not set — Java debugging unavailable", vim.log.levels.WARN)
		end

		local bundles = {}
		if java_debug_dir and java_debug_dir ~= "" then
			local pattern = java_debug_dir .. "/com.microsoft.java.debug.plugin-*.jar"
			vim.list_extend(bundles, vim.split(vim.fn.glob(pattern), "\n", { trimempty = true }))
		end

		local runtimes = (function()
			local home = vim.env.JAVA_HOME
			if not home or home == "" then
				return {}
			end
			local ok, lines = pcall(vim.fn.readfile, home .. "/release")
			if not ok then
				return {}
			end
			local version = table.concat(lines, "\n"):match('JAVA_VERSION="([%d%.]+)')
			if not version then
				return {}
			end
			local major = version:match("^1%.(%d+)") or version:match("^(%d+)")
			local name = major == "8" and "JavaSE-1.8" or ("JavaSE-" .. major)
			return { { name = name, path = home, default = true } }
		end)()

		local jdtls_cmd = { "jdtls" }
		if lombok_jar and lombok_jar ~= "" then
			table.insert(jdtls_cmd, "--jvm-arg=-javaagent:" .. lombok_jar)
		end

		local function get_workspace(root)
			local name = root:gsub("[/\\%s:]", "_"):gsub("^_+", "")
			return vim.fn.stdpath("data") .. "/jdtls-workspace/" .. name
		end

		local jdtls = require("jdtls")

		local function get_root()
			return vim.fs.root(0, { "mvnw", "gradlew", "settings.gradle", "settings.gradle.kts" })
				or vim.fs.root(0, { ".git" })
				or vim.fs.root(0, { "pom.xml", "build.gradle", "build.gradle.kts" })
				or vim.fn.getcwd()
		end

		local function on_attach(_, bufnr)
			local function map(mode, lhs, rhs, desc)
				vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, silent = true, desc = desc })
			end

			-- Java-specific keymaps only (generic LSP maps come from UserLspAttach)
			map("n", "<leader>ji", jdtls.organize_imports, "Organize imports")
			map("n", "<leader>jI", function()
				vim.lsp.buf.code_action({ context = { only = { "source.addImport" } }, apply = true })
			end, "Add import (cursor)")

			map("n", "<leader>jgs", function()
				vim.lsp.buf.code_action({ context = { only = { "source.generate.accessors" } }, apply = true })
			end, "Generate getters/setters")
			map("n", "<leader>jgt", function()
				vim.lsp.buf.code_action({ context = { only = { "source.generate.toString" } }, apply = true })
			end, "Generate toString")
			map("n", "<leader>jge", function()
				vim.lsp.buf.code_action({ context = { only = { "source.generate.hashCodeEquals" } }, apply = true })
			end, "Generate hashCode/equals")
			map("n", "<leader>jgc", function()
				vim.lsp.buf.code_action({ context = { only = { "source.generate.constructor" } }, apply = true })
			end, "Generate constructor")

			map("n", "<leader>jxv", jdtls.extract_variable, "Extract variable")
			map("x", "<leader>jxv", function()
				jdtls.extract_variable(true)
			end, "Extract variable (selection)")
			map("n", "<leader>jxc", jdtls.extract_constant, "Extract constant")
			map("x", "<leader>jxc", function()
				jdtls.extract_constant(true)
			end, "Extract constant (selection)")
			map("n", "<leader>jxm", jdtls.extract_method, "Extract method")
			map("x", "<leader>jxm", function()
				jdtls.extract_method(true)
			end, "Extract method (selection)")

			map("n", "<leader>jSa", function()
				vim.lsp.buf.code_action({ context = { only = { "source" } } })
			end, "Source actions")

			map("n", "<leader>jm", "<cmd>OverseerRun<cr>", "Run Maven / Gradle")
			map("n", "<leader>jw", "<cmd>JdtUpdateConfig<cr>", "Reload config")
			map("n", "<leader>jW", "<cmd>JdtCompile incremental<cr>", "Compile incremental")
			map("n", "<leader>jF", "<cmd>JdtCompile full<cr>", "Compile full")

			if #bundles > 0 then
				jdtls.setup_dap({ hotcodereplace = "auto", config_overrides = {} })
			end
		end

		local function make_config()
			local root = get_root()
			local workspace = get_workspace(root)
			return {
				cmd = vim.list_extend(vim.deepcopy(jdtls_cmd), { "-data", workspace }),
				root_dir = root,
				settings = {
					java = {
						project = { referencedLibraries = {} },
						eclipse = { downloadSources = true },
						maven = { downloadSources = true },
						gradle = { enabled = true },
						configuration = {
							updateBuildConfiguration = "automatic",
							runtimes = runtimes,
						},
						format = { enabled = false },
						signatureHelp = { enabled = true, description = { enabled = true } },
						contentProvider = { preferred = "fernflower" },
						completion = {
							favoriteStaticMembers = {
								"org.junit.jupiter.api.Assertions.*",
								"org.junit.jupiter.api.Assumptions.*",
								"org.mockito.Mockito.*",
								"org.mockito.ArgumentMatchers.*",
								"org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*",
								"org.springframework.test.web.servlet.result.MockMvcResultMatchers.*",
								"org.hamcrest.Matchers.*",
								"org.assertj.core.api.Assertions.*",
							},
							filteredTypes = {
								"com.sun.*",
								"io.micrometer.shaded.*",
								"java.awt.*",
								"jdk.*",
								"sun.*",
							},
							guessMethodArguments = "auto",
						},
						sources = { organizeImports = { starThreshold = 3, staticStarThreshold = 3 } },
						inlayHints = { parameterNames = { enabled = "all", exclusions = { "this" } } },
						referencesCodeLens = { enabled = true },
						implementationsCodeLens = { enabled = true },
						import = { gradle = { enabled = true }, maven = { enabled = true } },
						semanticHighlighting = { enabled = true },
						autobuild = { enabled = false },
						foldingRange = { enabled = false },
					},
				},
				init_options = {
					bundles = bundles,
					extendedClientCapabilities = (function()
						local ec = vim.deepcopy(require("jdtls.setup").extendedClientCapabilities)
						ec.resolveAdditionalTextEditsSupport = true
						ec.progressReportProvider = true
						return ec
					end)(),
				},
				handlers = {
					["workspace/didChangeWorkspaceFolders"] = function() end,
					["language/status"] = function(_, result)
						if result and result.type == "ServiceReady" and #bundles > 0 then
							require("jdtls.dap").setup_dap_main_class_configs()
						end
					end,
				},
				on_attach = on_attach,
				on_init = function(client)
					client:notify("workspace/didChangeConfiguration", { settings = client.config.settings })
				end,
			}
		end

		vim.api.nvim_create_autocmd("FileType", {
			group = vim.api.nvim_create_augroup("JdtlsAttach", { clear = true }),
			pattern = "java",
			callback = function()
				require("jdtls").start_or_attach(make_config())
			end,
		})

		jdtls.start_or_attach(make_config())
	end,
}
