-- lspconfig

local function all_lsp_config()
  -- simple ones
  vim.lsp.enable('hls')
  vim.lsp.enable('clangd')
  vim.lsp.enable('gdscript')
  vim.lsp.enable 'ts_ls'
  vim.lsp.enable('nil_ls')
  vim.lsp.enable('roslyn_ls')
  vim.lsp.enable('bashls')
  vim.lsp.enable('texlab')
  vim.lsp.enable('rust_analyzer')
  -- wtf dont know how to use this
  -- vim.lsp.enable('eslint')
  vim.lsp.enable('cssls')
  vim.lsp.enable('html')
  vim.lsp.enable('jsonls')

  -- lua_ls
  vim.lsp.config('lua_ls', {
    on_init = function(client)
      if client.workspace_folders then
        local path = client.workspace_folders[1].name
        if
            path ~= vim.fn.stdpath('config')
            and (vim.uv.fs_stat(path .. '/.luarc.json') or vim.uv.fs_stat(path .. '/.luarc.jsonc'))
        then
          return
        end
      end

      client.config.settings.Lua = vim.tbl_deep_extend('force', client.config.settings.Lua, {
        runtime = {
          version = 'LuaJIT',
          path = {
            'lua/?.lua',
            'lua/?/init.lua',
          },
        },
        workspace = {
          checkThirdParty = false,
          library = {
            vim.env.VIMRUNTIME
          }
        }
      })
    end,
    settings = {
      -- FIX: doesnt work! need to rewrite .editorconfig
      Lua = {}
    }
  })
  vim.lsp.enable 'lua_ls'

  -- python
  -- static diagnose with pyright
  -- other with ruff
  vim.lsp.config('pyright', {
    before_init = function(_, config)
      if not config.root_dir then
        return
      end

      for _, prefix in ipairs({ 'venv', '.venv' }) do
        local python = config.root_dir .. '/' .. prefix .. '/bin/python'
        if vim.fn.executable(python) == 1 then
          config.settings = vim.tbl_deep_extend(
            'force',
            config.settings or {},
            { python = { pythonPath = python } }
          )
          break
        end
      end
    end,
    settings = {
      python = {
        analysis = {
          useLibraryCodeForTypes = true,
          diagnosticSeverityOverrides = {
            -- disable pyright warning for unused, let ruff do this
            reportUnusedImport = 'none',
            reportUnusedVariable = 'none',
            reportUnusedClass = 'none',
            reportUnusedFunction = 'none',
          },
          typeCheckingMode = "basic",
          diagnosticMode = "workspace", -- check workspace
        },
      },
    },
  })
  vim.lsp.config('ruff', {
    capabilities = {
      general = {
        positionEncodings = { "utf-16" }
      }
    }
  })
  vim.lsp.enable('pyright')
  vim.lsp.enable('ruff')

  -- qmlls
  -- on arch, qmlls is packaged in qt6-declarative
  -- as binary `qmlls6`.
  -- see `pacman -Ql qt6-declarative`
  vim.lsp.config('qmlls', {
    cmd = { 'qmlls6' }
  })
  vim.lsp.enable('qmlls')

  -- lean
  vim.lsp.config['leanls'] = {
    cmd = { 'lean', '--server' },
    filetypes = { 'lean' },
    root_markers = { 'lakefile.toml' },
  }
  vim.lsp.enable('leanls')
end

local lspconfig = {
  "neovim/nvim-lspconfig",
  lazy = false,
  config = all_lsp_config,
}

return lspconfig
