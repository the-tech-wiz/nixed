{
  inputs,
  lib,
  ...
}: {
  flake.modules.homeManager.programs = {pkgs, ...}: {
    imports = [inputs.lazyvim.homeManagerModules.default];
    programs.lazyvim = {
      enable = true;
      configFiles = ./.;
      config = {
        keymaps = ''
          local map = vim.keymap.set
          -- move lines
          map("n", "<A-j>", "<cmd>execute 'move .+' . v:count1<cr>==", { desc = "Move Down" })
          map("n", "<A-k>", "<cmd>execute 'move .-' . (v:count1 + 1)<cr>==", { desc = "Move Up" })
          map("i", "<A-j>", "<esc><cmd>m .+1<cr>==gi", { desc = "Move Down" })
          map("i", "<A-k>", "<esc><cmd>m .-2<cr>==gi", { desc = "Move Up" })
          map("v", "<A-j>", ":<C-u>execute \"'<,'>move '>+\" . v:count1<cr>gv=gv", { desc = "Move Down" })
          map("v", "<A-k>", ":<C-u>execute \"'<,'>move '<-\" . (v:count1 + 1)<cr>gv=gv", { desc = "Move Up" })
          -- quick find keymaps
          map("n", "<C-p>", ":Telescope keymaps<CR>")
          -- no finagling with macro recording
          map("n","q","")
        '';
        autocmds = ''
          vim.api.nvim_create_autocmd("FileType", {
              pattern = "rust",
              callback = function()
                vim.opt_local.shiftwidth = 2
                vim.opt_local.tabstop = 2
                vim.opt_local.softtabstop = 2
                vim.opt_local.expandtab = true
              end,
            })'';
      };
      ignoreBuildNotifications = true;
      extras = {
        # TODO: add LSP: arduino, esp32, (potentially) basedpyright fix
        lang =
          lib.genAttrs
          [
            # tooling
            "nix"
            "git"
            "docker"

            # markup
            "typst"
            "tex"
            "json"
            "markdown"
            "toml"
            "yaml"

            # programming
            "clangd"
            "rust"
            "scala"
            "haskell"
            "python"
            "dotnet"
            "lean"
          ]
          (_: {
            enable = true;
            installDependencies = true;
          });
        coding = {yanky.enable = true;};
      };
      extraPackages = with pkgs; [
        # Nix
        nixd # LSP
        alejandra # formatter

        # Lua
        stylua

        # Markdown, Web, etc.
        prettier
      ];
    };
  };
}
