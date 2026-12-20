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
  -- Set your preferred provider. Defaults are fine for first launch.
  -- provider = 'claude',
  -- providers = {
  --   claude = {
  --     endpoint = 'https://api.anthropic.com',
  --     model = 'claude-sonnet-4-20250514',
  --   },
  -- },
  instructions_file = 'avante.md',
}
