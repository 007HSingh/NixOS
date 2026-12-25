{
  lib,
  config,
  pkgs,
  ...
}:

let
  cfg = config.modules.home.neovim;
  pythonWithDebugpy = pkgs.python3.withPackages (pythonPackages: [ pythonPackages.debugpy ]);

  p = name: pkg: {
    inherit name;
    path = pkg;
  };

  vp = pkgs.vimPlugins;

  lsp-endhints = pkgs.vimUtils.buildVimPlugin {
    pname = "nvim-lsp-endhints";
    version = "2026-08-03";
    src = pkgs.fetchFromGitHub {
      owner = "chrisgrieser";
      repo = "nvim-lsp-endhints";
      rev = "3224a1c1b2fe1b067049764a154d4d727425fa6d";
      hash = "sha256-OYINp7BgZ108BnGGAiB9teis9TRIw4C+afX9rvByt2Q=";
    };
  };

  treesitterWithGrammars = vp.nvim-treesitter.withPlugins (
    ps: with ps; [
      bash
      c
      cpp
      comment
      dockerfile
      go
      java
      javascript
      kotlin
      lua
      markdown
      markdown_inline
      nix
      python
      regex
      rust
      scss
      sql
      toml
      tsx
      typescript
      vim
      vimdoc
      yaml
    ]
  );

  treesitterFull = pkgs.symlinkJoin {
    name = "nvim-treesitter-full";
    paths = lib.unique (
      [ treesitterWithGrammars ]
      ++ treesitterWithGrammars.passthru.dependencies
      ++ lib.concatMap (d: d.passthru.dependencies or [ ]) treesitterWithGrammars.passthru.dependencies
    );
  };

  pluginList = [
    (p "lazy.nvim" vp.lazy-nvim)

    (p "catppuccin" vp.catppuccin-nvim)

    (p "lualine.nvim" vp.lualine-nvim)
    (p "bufferline.nvim" vp.bufferline-nvim)
    (p "nvim-notify" vp.nvim-notify)
    (p "noice.nvim" vp.noice-nvim)
    (p "nui.nvim" vp.nui-nvim)
    (p "nvim-colorizer.lua" vp.nvim-colorizer-lua)
    (p "snacks.nvim" vp.snacks-nvim)
    (p "rainbow-delimiters.nvim" vp.rainbow-delimiters-nvim)
    (p "vim-illuminate" vp.vim-illuminate)
    (p "render-markdown.nvim" vp.render-markdown-nvim)
    (p "trouble.nvim" vp.trouble-nvim)
    (p "helpview.nvim" vp.helpview-nvim)
    (p "fidget.nvim" vp.fidget-nvim)

    (p "nvim-tree.lua" vp.nvim-tree-lua)
    (p "nvim-web-devicons" vp.nvim-web-devicons)

    (p "nvim-autopairs" vp.nvim-autopairs)
    (p "nvim-surround" vp.nvim-surround)
    (p "todo-comments.nvim" vp.todo-comments-nvim)
    (p "which-key.nvim" vp.which-key-nvim)
    (p "flash.nvim" vp.flash-nvim)
    (p "toggleterm.nvim" vp.toggleterm-nvim)
    (p "vim-matchup" vp.vim-matchup)
    (p "yanky.nvim" vp.yanky-nvim)
    (p "grug-far.nvim" vp.grug-far-nvim)

    (p "mini.animate" vp.mini-animate)
    (p "zen-mode.nvim" vp.zen-mode-nvim)
    (p "twilight.nvim" vp.twilight-nvim)

    (p "telescope.nvim" vp.telescope-nvim)
    (p "telescope-fzf-native.nvim" vp.telescope-fzf-native-nvim)
    (p "telescope-ui-select.nvim" vp.telescope-ui-select-nvim)
    (p "telescope-file-browser.nvim" vp.telescope-file-browser-nvim)

    (p "nvim-treesitter" treesitterFull)
    (p "nvim-treesitter-context" vp.nvim-treesitter-context)
    (p "nvim-treesitter-textobjects" vp.nvim-treesitter-textobjects)

    (p "blink.cmp" vp.blink-cmp)
    (p "blink.compat" vp.blink-compat)
    (p "friendly-snippets" vp.friendly-snippets)

    (p "nvim-lspconfig" vp.nvim-lspconfig)
    (p "SchemaStore.nvim" vp.SchemaStore-nvim)
    (p "aerial.nvim" vp.aerial-nvim)
    (p "lazydev.nvim" vp.lazydev-nvim)
    (p "conform.nvim" vp.conform-nvim)
    (p "nvim-lint" vp.nvim-lint)
    (p "inc-rename.nvim" vp.inc-rename-nvim)

    (p "gitsigns.nvim" vp.gitsigns-nvim)
    (p "neogit" vp.neogit)
    (p "diffview.nvim" vp.diffview-nvim)

    (p "nvim-dap" vp.nvim-dap)
    (p "nvim-dap-ui" vp.nvim-dap-ui)
    (p "nvim-nio" vp.nvim-nio)
    (p "nvim-dap-python" vp.nvim-dap-python)
    (p "nvim-dap-virtual-text" vp.nvim-dap-virtual-text)
    (p "telescope-dap.nvim" vp.telescope-dap-nvim)

    (p "crates.nvim" vp.crates-nvim)
    (p "nvim-lsp-endhints" lsp-endhints)

    (p "dropbar.nvim" vp.dropbar-nvim)
    (p "tiny-inline-diagnostic.nvim" vp.tiny-inline-diagnostic-nvim)

    (p "nvim-jdtls" vp.nvim-jdtls)
    (p "neotest" vp.neotest)
    (p "neotest-java" vp.neotest-java)

    (p "vim-dadbod" vp.vim-dadbod)
    (p "vim-dadbod-ui" vp.vim-dadbod-ui)
    (p "vim-dadbod-completion" vp.vim-dadbod-completion)

    (p "undotree" vp.undotree)
    (p "persistence.nvim" vp.persistence-nvim)
    (p "nvim-ufo" vp.nvim-ufo)
    (p "promise-async" vp.promise-async)
    (p "statuscol.nvim" vp.statuscol-nvim)
    (p "cord.nvim" vp.cord-nvim)

    (p "hlchunk.nvim" vp.hlchunk-nvim)

    (p "plenary.nvim" vp.plenary-nvim)
    (p "overseer.nvim" vp.overseer-nvim)
  ];

  nixPluginPath = pkgs.linkFarm "nvim-nix-plugins" pluginList;
in
{
  options.modules.home.neovim.enable = lib.mkEnableOption "neovim editor";

  config = lib.mkIf cfg.enable {
    programs.neovim = {
      enable = true;
      sideloadInitLua = true;
      defaultEditor = true;
      viAlias = true;
      vimAlias = true;
      withPython3 = false;
      withRuby = false;

      extraWrapperArgs = [
        "--set"
        "LOMBOK_JAR"
        "${pkgs.lombok}/share/java/lombok.jar"
        "--set"
        "JAVA_DEBUG_DIR"
        "${pkgs.vscode-extensions.vscjava.vscode-java-debug}/share/vscode/extensions/vscjava.vscode-java-debug/server"
        "--set"
        "DEBUGPY_PATH"
        "${pythonWithDebugpy}/bin/python"
        "--set"
        "CODELLDB_PATH"
        "${pkgs.vscode-extensions.vadimcn.vscode-lldb}/share/vscode/extensions/vadimcn.vscode-lldb/adapter/codelldb"
        "--set"
        "JAVA_HOME"
        "${pkgs.jdk21.home}"
        "--set"
        "NVIM_NIX_PLUGINS"
        "${nixPluginPath}"
      ];

      extraPackages = with pkgs; [
        nixd
        lua-language-server
        yaml-language-server
        dockerfile-language-server
        docker-compose-language-service
        pyright
        rust-analyzer
        bash-language-server
        jdt-language-server
        clang-tools
        marksman
        taplo
        typescript-language-server
        lemminx
        (pkgs.callPackage ../../pkgs/kotlin-lsp.nix { })

        nixfmt
        stylua
        shfmt
        kdlfmt
        ruff
        prettier
        google-java-format
        luajitPackages.luacheck
        shellcheck
        markdownlint-cli2
        statix
        deadnix
        eslint_d
        rustfmt

        tree-sitter
      ];
    };
  };
}
