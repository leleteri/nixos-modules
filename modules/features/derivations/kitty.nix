{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.kittyConfig = {
    pkgs,
    lib,
    ...
  }: {
    font = {
      name = "JetBrainsMono NF Medium";
      size = 14;
    };

    settings = {
      cursor_shape = "block";
      cursor_trail = 3;
      cursor_trail_decay = "0.1 0.4";
      background_opacity = 0.8;
      # background_blur = 1;
      hide_window_decorations = "yes";
      confirm_os_window_close = 0;
      # clipboard_control = "write-clipboard write-primary read-clipboard read-primary";
      scrollback_pager = ''nvim -c "set nolist showtabline=0 foldcolumn=0" -c "autocmd TermOpen * lua vim.wo.number = true; vim.defer_fn(function() vim.cmd('normal! G'); vim.fn.search('[^[:space:]]', 'bW') end, 50)" -c "map q :qa!<CR>" -c "set clipboard+=unnamedplus" -c "silent write! /tmp/kitty_scrollback_buffer | te cat /tmp/kitty_scrollback_buffer -"'';
    };
  };

  perSystem = {
    pkgs,
    lib,
    ...
  }: {
    packages.kitty = inputs.wrapper-modules.wrappers.kitty.wrap {
      inherit pkgs;
      imports = [
        self.nixosModules.kittyConfig
      ];
    };

    packages.kittyCorvine = inputs.wrapper-modules.wrappers.kitty.wrap {
      inherit pkgs;
      themeFile = "Corvine";
      imports = [
        self.nixosModules.kittyConfig
      ];
    };

    packages.kittyTokyonight = inputs.wrapper-modules.wrappers.kitty.wrap {
      inherit pkgs;
      themeFile = "tokyo_night_storm";
      imports = [
        self.nixosModules.kittyConfig
      ];
    };
  };
}
