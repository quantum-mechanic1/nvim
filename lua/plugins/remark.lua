-- Review comments on code, exported in one go to an AI assistant or a GitHub PR.
-- Comment in the real file, not in a diff pane (diffview's old side etc).
return {
    {
        "smnatale/remark.nvim",
        -- The plugin only defines commands at startup and loads the rest on demand,
        -- so skip lazy-loading: it keeps :checkhealth remark and :h remark working.
        lazy = false,
        keys = {
            { "<leader>rc", "<cmd>RemarkComment<cr>", mode = { "n", "x" }, desc = "Comment on line/selection" },
            { "<leader>rf", "<cmd>RemarkComment!<cr>", desc = "Comment on file" },
            { "<leader>rl", "<cmd>RemarkComments<cr>", desc = "List comments" },
            { "<leader>re", "<cmd>RemarkEdit<cr>", desc = "Edit comment" },
            { "<leader>rx", "<cmd>RemarkDelete<cr>", desc = "Delete comment" },
            { "<leader>rd", "<cmd>RemarkDone<cr>", desc = "Done: copy review to clipboard" },
            { "<leader>rv", "<cmd>RemarkView<cr>", desc = "View review" },
            { "<leader>rq", "<cmd>RemarkExport quickfix<cr>", desc = "Comments to quickfix" },
            { "<leader>rg", "<cmd>RemarkExport github<cr>", desc = "Export as GitHub PR review" },
            { "<leader>rs", "<cmd>RemarkStart<cr>", desc = "Start fresh review" },
            { "<leader>rX", "<cmd>RemarkClear<cr>", desc = "Clear all comments" },
        },
        opts = {},
    },
    {
        "folke/which-key.nvim",
        opts = {
            spec = {
                { "<leader>r", group = "review", mode = { "n", "x" } },
            },
        },
    },
}
