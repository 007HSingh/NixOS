return {
	"neovim/nvim-lspconfig",
	event = { "BufReadPre", "BufNewFile" },
	dependencies = { "b0o/SchemaStore.nvim" },
	config = function()
		local capabilities = require("blink.cmp").get_lsp_capabilities()

		vim.diagnostic.config({
			virtual_text = {
				spacing = 4,
				source = "if_many",
				prefix = function(d)
					return ({ [1] = " ", [2] = " ", [3] = " ", [4] = "󰌵 " })[d.severity] or "● "
				end,
			},
			virtual_lines = false,
			signs = {
				text = { [1] = " ", [2] = " ", [3] = " ", [4] = "󰌵 " },
			},
			underline = true,
			update_in_insert = false,
			severity_sort = true,
			float = { focusable = true, source = true, header = "", prefix = "", max_width = 100 },
		})

		vim.api.nvim_create_autocmd("LspAttach", {
			group = vim.api.nvim_create_augroup("UserLspAttach", { clear = true }),
			callback = function(ev)
				local client = vim.lsp.get_client_by_id(ev.data.client_id)
				if not client then
					return
				end
				local bufnr = ev.buf
				local function map(mode, lhs, rhs, desc)
					vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, silent = true, desc = desc })
				end

				local function peek_definition()
					local params = vim.lsp.util.make_position_params(0, client.offset_encoding)
					vim.lsp.buf_request(0, "textDocument/definition", params, function(_, result)
						if not result or vim.tbl_isempty(result) then
							return
						end
						local target = vim.islist(result) and result[1] or result
						vim.lsp.util.preview_location(target)
					end)
				end

				map("n", "gd", vim.lsp.buf.definition, "Go to definition")
				map("n", "gD", vim.lsp.buf.declaration, "Go to declaration")
				map("n", "gi", vim.lsp.buf.implementation, "Go to implementation")
				map("n", "gr", vim.lsp.buf.references, "References")
				map("n", "gt", vim.lsp.buf.type_definition, "Type definition")
				map("n", "<leader>cp", peek_definition, "Peek definition")
				map("n", "<leader>ca", vim.lsp.buf.code_action, "Code action")
				map("x", "<leader>ca", vim.lsp.buf.code_action, "Code action (range)")
				map("n", "<leader>cr", function()
					vim.cmd("IncRename " .. vim.fn.expand("<cword>"))
				end, "Rename")
				map("n", "<leader>co", "<cmd>Trouble symbols toggle focus=true<cr>", "Symbols outline")
				map("n", "<leader>cL", vim.lsp.codelens.run, "Code lens")
				map("n", "<leader>wa", vim.lsp.buf.add_workspace_folder, "Add workspace folder")
				map("n", "<leader>wr", vim.lsp.buf.remove_workspace_folder, "Remove workspace folder")

				if client:supports_method("textDocument/inlayHint") then
					vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
					map("n", "<leader>th", function()
						local en = vim.lsp.inlay_hint.is_enabled({ bufnr = bufnr })
						vim.lsp.inlay_hint.enable(not en, { bufnr = bufnr })
					end, "Toggle inlay hints")
				end

				if client:supports_method("textDocument/codeLens") then
					vim.lsp.codelens.enable(true, { bufnr = bufnr })
				end
			end,
		})

		local schemastore = require("schemastore")

		local servers = {
			lua_ls = {
				settings = {
					Lua = {
						hint = { enable = true, setType = true, paramName = "All", paramType = true },
						workspace = { checkThirdParty = false },
						telemetry = { enable = false },
						completion = { callSnippet = "Replace" },
					},
				},
			},
			pyright = {
				settings = {
					python = {
						analysis = {
							typeCheckingMode = "standard",
							autoSearchPaths = true,
							useLibraryCodeForTypes = true,
							diagnosticMode = "workspace",
							inlayHints = {
								variableTypes = true,
								functionReturnTypes = true,
								callArgumentNames = true,
								pytestParameters = true,
							},
						},
					},
				},
			},
			rust_analyzer = {
				settings = {
					["rust-analyzer"] = {
						inlayHints = {
							chainingHints = { enable = true },
							closingBraceHints = { enable = true, minLines = 25 },
							closureReturnTypeHints = { enable = "with_block" },
							lifetimeElisionHints = { enable = "skip_trivial" },
							parameterHints = { enable = true },
							typeHints = { enable = true },
						},
						check = { command = "clippy" },
						cargo = { features = "all" },
						procMacro = { enable = true },
					},
				},
			},
			nixd = (function()
				local flake = vim.env.NH_FLAKE or vim.fn.expand("~/nixos-config")
				local host = ('(builtins.getFlake "%s").nixosConfigurations.predator'):format(flake)
				return {
					settings = {
						nixd = {
							formatting = { command = { "nixfmt" } },
							nixpkgs = { expr = host .. ".pkgs" },
							options = {
								nixos = { expr = host .. ".options" },
								["home-manager"] = {
									expr = host .. ".options.home-manager.users.type.getSubOptions []",
								},
							},
						},
					},
				}
			end)(),
			kotlin_lsp = {
				cmd = { "kotlin-lsp", "--stdio" },
			},
			taplo = {},
			lemminx = {},
			bashls = {},
			yamlls = {
				settings = {
					yaml = {
						schemaStore = { enable = false, url = "" },
						schemas = schemastore.yaml.schemas({
							extra = {
								{
									name = "Spring Boot application.yml",
									description = "Spring Boot application configuration",
									fileMatch = {
										"application.yml",
										"application.yaml",
										"application-*.yml",
										"application-*.yaml",
										"bootstrap.yml",
										"bootstrap.yaml",
										"bootstrap-*.yml",
										"bootstrap-*.yaml",
									},
									url = "https://www.schemastore.org/schemas/json/spring-boot-application.json",
								},
							},
						}),
						validate = true,
						completion = true,
						hover = true,
						format = { enable = true },
						editor = { tabSize = 2 },
					},
				},
			},
			dockerls = {},
			docker_compose_language_service = {},
			marksman = {},
			ts_ls = {},
			clangd = {
				cmd = { "clangd", "--background-index", "--clang-tidy", "--header-insertion=iwyu" },
				init_options = {
					clangdFileStatus = true,
					usePlaceholders = true,
					completeUnimported = true,
				},
			},
		}

		vim.lsp.config("*", { capabilities = capabilities })

		for name, extra in pairs(servers) do
			vim.lsp.config(name, extra)
		end
		vim.lsp.enable(vim.tbl_keys(servers))
	end,
}
