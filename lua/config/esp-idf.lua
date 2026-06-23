local M = {}

local function is_esp_idf()
  local root = require("lazyvim.util").get_root()
  if not root then
    return false
  end
  return vim.fn.filereadable(root .. "/sdkconfig") == 1
end

function M.setup()
  if not is_esp_idf() then
    return
  end

  local idf = os.getenv("IDF_PATH") or "/home/jp/esp/esp-idf"
  local function idf_cmd(cmd)
    return string.format("bash -c 'source %s/export.sh && %s'", idf, cmd)
  end

  local map = vim.keymap.set
  local opts = { buffer = 0, remap = false }

  map("n", "<leader>eb", function()
    require("toggleterm").exec(idf_cmd("idf.py build"), 1)
  end, vim.tbl_extend("force", opts, { desc = "ESP-IDF Build" }))

  map("n", "<leader>ef", function()
    require("toggleterm").exec(idf_cmd("idf.py flash"), 1)
  end, vim.tbl_extend("force", opts, { desc = "ESP-IDF Flash" }))

  map("n", "<leader>em", function()
    require("toggleterm").exec(idf_cmd("idf.py monitor"), 1)
  end, vim.tbl_extend("force", opts, { desc = "ESP-IDF Monitor" }))

  map("n", "<leader>ec", function()
    require("toggleterm").exec(idf_cmd("idf.py menuconfig"), 1)
  end, vim.tbl_extend("force", opts, { desc = "ESP-IDF Menuconfig" }))

  map("n", "<leader>ed", function()
    require("toggleterm").exec("bash -c 'idf.py compiledb'", 1)
  end, vim.tbl_extend("force", opts, { desc = "ESP-IDF Compile DB" }))
end

return M
