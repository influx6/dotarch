return {
  {
    "mason-org/mason.nvim",
    dependencies = {
      "mason-org/mason-lspconfig.nvim",
    },
    opts = {
      -- Trimmed to the stacks actually used: JS/TS/Node, Haskell, Rust,
      -- Java, Ruby, shell, C/C++, plus the Lua/markdown/LaTeX/docker/cmake
      -- tooling wired up in this config. LazyVim extras add their own
      -- packages on top of this list.
      ensure_installed = {
        -- JavaScript / TypeScript / Node
        "typescript-language-server",
        "prettier",
        "eslint_d",
        "eslint-lsp",
        "html-lsp",
        "css-lsp",
        "tailwindcss-language-server",
        "emmet-ls",
        "graphql-language-service-cli",
        "json-lsp",
        "yaml-language-server",
        "taplo",
        "yamlfmt",
        "jq",
        "yq",
        "actionlint",
        -- Python
        "pyright",
        "ruff",
        "black",
        "blackd-client",
        "flake8",
        "isort",
        "pylint",
        "mypy",
        -- Go
        "gopls",
        "goimports",
        "gofumpt",
        "gomodifytags",
        "impl",
        "golangci-lint",
        "delve",
        "staticcheck",
        "gotests",
        "gotestsum",
        "golines",
        -- Terraform
        "terraform-ls",
        "tflint",
        "tfsec",
        "hclfmt",
        -- Helm / GLSL / Deno
        "helm-ls",
        "glsl_analyzer",
        "deno",
        -- Ansible
        "ansible-language-server",
        "ansible-lint",
        -- Lua / Neovim config
        "lua-language-server",
        "stylua",
        "tree-sitter-cli",
        -- Haskell (HLS itself comes from ghcup; see plugin-haskell.lua)
        "hlint",
        -- Rust
        "bacon",
        "bacon-ls",
        -- Java
        "jdtls",
        "java-debug-adapter",
        "java-test",
        -- Ruby
        "ruby-lsp",
        "rubocop",
        "erb-formatter",
        "erb-lint",
        -- Shell
        "bash-language-server",
        "shfmt",
        "bash-debug-adapter",
        -- C / C++
        "clangd",
        "cpptools",
        "codelldb",
        "clang-format",
        "cmakelang",
        "cmakelint",
        "neocmakelsp",
        -- Markdown / docs
        "marksman",
        "markdownlint-cli2",
        "markdown-toc",
        "typos",
        "typos-lsp",
        -- LaTeX / PDF helpers
        "texlab",
        "latexindent",
        "tex-fmt",
        "bibtex-tidy",
        -- Docker
        "dockerfile-language-server",
        "docker-compose-language-service",
        "hadolint",
        -- Misc helpers
        "colorgen-nvim",
        -- Kept for plugin-python.lua's dap-python wiring
        "debugpy",
      },
      ui = {
        icons = {
          package_installed = "✓",
          package_pending = "➜",
          package_uninstalled = "✗",
        },
      },
    },
    config = function(_, opts)
      local mason = require("mason")
      local mason_lspconfig = require("mason-lspconfig")

      if vim.g.lazyvim_rust_diagnostics == "bacon-ls" then
        vim.list_extend(opts.ensure_installed, { "bacon", "bacon-ls" })
      end

      mason.setup(opts)

      local mr = require("mason-registry")
      mr:on("package:install:success", function()
        vim.defer_fn(function()
          -- trigger FileType event to possibly load this newly installed LSP server
          require("lazy.core.handler.event").trigger({
            event = "FileType",
            buf = vim.api.nvim_get_current_buf(),
          })
        end, 100)
      end)

      mr.refresh(function()
        for _, tool in ipairs(opts.ensure_installed) do
          local p = mr.get_package(tool)
          if not p:is_installed() then
            p:install()
          end
        end
      end)

      mason_lspconfig.setup({
        ensure_installed = {
          "vtsls",
          "html",
          "cssls",
          "tailwindcss",
          "lua_ls",
          "graphql",
          "emmet_ls",
          "pyright",
          "gopls",
        },
      })
    end,
  },

  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    opts = {
      ensure_installed = {
        "prettier", -- prettier formatter
        "stylua", -- lua formatter
        "isort", -- python formatter
        "black", -- python formatter
        "pylint", -- python linter
        "eslint_d", -- js linter/formatter
      },
    },
    dependencies = {
      "mason-org/mason.nvim",
    },
  },
}
