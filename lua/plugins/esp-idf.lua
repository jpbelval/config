return {
  -- C/C++ LSP support via clangd (uses .clangd at project root)
  { import = "lazyvim.plugins.extras.lang.clangd" },

  -- CMake support (syntax highlighting, LSP)
  { import = "lazyvim.plugins.extras.lang.cmake" },

  -- Ensure tools are installed via Mason
  {
    "williamboman/mason.nvim",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed or {}, {
        "clangd",
        "cmake-language-server",
      })
    end,
  },

  -- Ensure C/C++/CMake treesitter parsers
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed, {
        "c",
        "cpp",
        "cmake",
      })
    end,
  },

  -- ESP-IDF task runner keymaps using ToggleTerm
  {
    "akinsho/toggleterm.nvim",
    keys = {
      {
        "<leader>eb",
        function()
          local idf = os.getenv("IDF_PATH") or "/home/jp/esp/esp-idf"
          require("toggleterm").exec(string.format("bash -c 'source %s/export.sh && idf.py build'", idf), 1)
        end,
        desc = "ESP-IDF Build",
      },
      {
        "<leader>ef",
        function()
          local idf = os.getenv("IDF_PATH") or "/home/jp/esp/esp-idf"
          require("toggleterm").exec(string.format("bash -c 'source %s/export.sh && idf.py flash'", idf), 1)
        end,
        desc = "ESP-IDF Flash",
      },
      {
        "<leader>em",
        function()
          local idf = os.getenv("IDF_PATH") or "/home/jp/esp/esp-idf"
          require("toggleterm").exec(string.format("bash -c 'source %s/export.sh && idf.py monitor'", idf), 1)
        end,
        desc = "ESP-IDF Monitor",
      },
      {
        "<leader>ec",
        function()
          local idf = os.getenv("IDF_PATH") or "/home/jp/esp/esp-idf"
          require("toggleterm").exec(string.format("bash -c 'source %s/export.sh && idf.py menuconfig'", idf), 1)
        end,
        desc = "ESP-IDF Menuconfig",
      },
      {
        "<leader>ed",
        function()
          require("toggleterm").exec("bash -c 'idf.py compiledb'", 1)
        end,
        desc = "ESP-IDF Compile DB",
      },
    },
  },
}
