-- lua/plugins/vimtex.lua
-- VimTeX: LaTeX editing, compilation, and PDF viewer integration

return {
    addon = {
        src = 'https://github.com/lervag/vimtex',
        name = 'vimtex',
    },
    setup = function()
        -- Viewer: Okular via VimTeX's generic viewer interface.
        -- The options enable forward search (@pdf / @line are substituted
        -- by VimTeX); the default is just '@pdf', which loses the line sync.
        vim.g.vimtex_view_general_viewer = 'okular'
        vim.g.vimtex_view_general_options = '--unique file:@pdf\\#src:@line@tex'

        -- Put latexmk's auxiliary/output files in ./aux
        vim.g.vimtex_compiler_latexmk = {
            aux_dir = 'aux',
        }
    end,
}

