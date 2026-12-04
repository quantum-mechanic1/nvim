return {
    "neovim/nvim-lspconfig",
    opts = {
        servers = {
            cssls = {},
            sourcekit = {},
            htmx = {
                filetypes_include = {
                    "html",
                    "templ",
                },
            },
            templ = {},
            tailwindcss = {},
            gopls = {
                env = {
                    -- Replace these with the output from `tinygo info -target nano-rp2040`
                    -- GOOS = "linux",
                    -- GOARCH = "arm",
                    -- GOROOT = "/Users/john/Library/Caches/tinygo/goroot-117665449d30e705862af4f4b9fd82f02e2821bf626daea90cb1a24977435be4",
                    -- GOFLAGS = "-tags=cortexm,baremetal,linux,arm,rp2040,rp,nano_rp2040,ninafw,ninafw_machine_init,tinygo,purego,osusergo,math_big_pure_go,gc.conservative,scheduler.tasks,serial.usb,tinygo.unicore",
                },
            },
            -- golangci_lint_ls = {},
            sqlls = {},
        },
    },
}
