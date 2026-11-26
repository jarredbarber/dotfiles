local function resolve_cmd(bin, fallback)
  if vim.fn.executable(bin) == 1 then
    return bin
  end
  return vim.fn.expand(fallback)
end

return {
  {
    "carlos-algms/agentic.nvim",
    cond = function()
      return vim.g.vscode == nil
    end,
    ---@type agentic.PartialUserConfig
    opts = {
      provider = "antigravity-acp",
      acp_providers = {
        ["antigravity-acp"] = {
          name = "Antigravity ACP",
          command = resolve_cmd("agy", "~/.local/bin/agy"),
          args = { "acp" },
          env = {},
        },
        ["gemini-acp"] = {
          command = resolve_cmd("gemini", "/opt/homebrew/bin/gemini"),
        },
        ["opencode-acp"] = {
          command = resolve_cmd("opencode", "~/.opencode/bin/opencode"),
        },
      },
    },
    -- Avoids conflicting with toggleterm's <C-\> mapping
    keys = {
      {
        "<leader>aa",
        function()
          require("agentic").toggle()
        end,
        mode = { "n", "v" },
        desc = "Toggle Agentic Chat",
      },
      {
        "<leader>ac",
        function()
          require("agentic").add_selection_or_file_to_context()
        end,
        mode = { "n", "v" },
        desc = "Add file or selection to Agentic",
      },
      {
        "<leader>an",
        function()
          require("agentic").new_session()
        end,
        mode = { "n", "v" },
        desc = "New Agentic Session",
      },
      {
        "<leader>ar",
        function()
          require("agentic").restore_session()
        end,
        mode = { "n", "v" },
        desc = "Restore Agentic Session",
      },
      {
        "<leader>ad",
        function()
          require("agentic").add_current_line_diagnostics()
        end,
        mode = { "n" },
        desc = "Add line diagnostic to Agentic",
      },
      {
        "<leader>aD",
        function()
          require("agentic").add_buffer_diagnostics()
        end,
        mode = { "n" },
        desc = "Add buffer diagnostics to Agentic",
      },
    },
  },
}
