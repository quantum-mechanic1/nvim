return {
    "sindrets/diffview.nvim",
    cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory" },
    keys = {
        {
            "<leader>gv",
            function()
                if require("diffview.lib").get_current_view() then
                    vim.cmd("DiffviewClose")
                    return
                end
                vim.ui.input({ prompt = "Review against: ", default = "main" }, function(base)
                    if base and base ~= "" then
                        vim.cmd("DiffviewOpen " .. base .. "...HEAD")
                    end
                end)
            end,
            desc = "Toggle branch review",
        },
    },
    opts = {},
}
