-- avante.nvim — AI coding assistant
-- https://github.com/avante-corp/avante.nvim
--
-- After first install, restart Neovim and run :AvanteBuild
-- (or have cargo available so the PackChanged autocmd can build it).

-- Build native libs on install/update
vim.api.nvim_create_autocmd('PackChanged', {
  callback = function(ev)
    if ev.data.spec.name == 'avante.nvim' and (ev.data.kind == 'install' or ev.data.kind == 'update') then
      -- Prefer prebuilt binaries via :AvanteBuild; uncomment the next line to build from source instead
      -- vim.system({ 'make' }, { cwd = ev.data.path }):wait()
      vim.notify('avante.nvim installed/updated. Run :AvanteBuild to fetch native libraries.', vim.log.levels.INFO)
    end
  end,
})

vim.pack.add {
  {
    src = 'https://github.com/avante-corp/avante.nvim',
    version = 'v0.5.0',
  },
  -- Required
  'https://github.com/MunifTanjim/nui.nvim',
  'https://github.com/ColinKennedy/mega.logging',
  'https://github.com/ColinKennedy/mega.cmdparse',
  -- Optional but useful
  'https://github.com/MeanderingProgrammer/render-markdown.nvim',
  'https://github.com/HakonHarnes/img-clip.nvim',
}

require('avante').setup {
  -- Grok / xAI
  -- Set your key with: export XAI_API_KEY=your-key
  -- (or AVANTE_XAI_API_KEY for scoped keys)
  provider = 'xai',
  providers = {
    xai = {
      __inherited_from = 'openai',
      endpoint = 'https://api.x.ai/v1',
      -- grok-code-fast-1 was retired May 2026.
      -- Current coding model: grok-build-0.1
      -- General-purpose flagship: grok-4.3 or grok-4.7
      model = 'grok-4.3',
      api_key_name = 'XAI_API_KEY',
    },
  },
  instructions_file = 'avante.md',
}
