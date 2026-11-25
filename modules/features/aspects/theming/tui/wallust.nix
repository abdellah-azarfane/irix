{ self, inputs, ... }:
{
  flake.nixosModules.wallust =
    {
      pkgs,
      config,
      lib,
      ...
    }:
    let
      username = config.preferences.user.name;
    in
    {
      home-manager.users.${username} =
        { config, ... }:
        {
          programs.wallust = {
            enable = true;

            settings = {
              templates = {
                kitty = {
                  template = "kitty-colors.tmpl";
                  target = "~/.config/kitty/themes/wallust.conf";
                };

                yazi = {
                  template = "yazi-colors.tmpl";
                  target = "~/.config/yazi/flavors/wallust.yazi/flavor.toml";
                };

              };
            };
          };

          # ---------------------------------------------------------
          # Template Target Directories (.keep)
          # ---------------------------------------------------------
          xdg.configFile."yazi/flavors/wallust.yazi/.keep".text = "";

          # ---------------------------------------------------------
          # Template Definitions
          # ---------------------------------------------------------

          xdg.configFile."wallust/templates/kitty-colors.tmpl".text = ''
            # Kitty Wallust Template
            background {{background}}
            foreground {{foreground}}
            cursor {{cursor}}
            cursor_text_color {{background}}
            selection_background {{color8}}
            selection_foreground {{foreground}}

            color0 {{color0}}
            color1 {{color1}}
            color2 {{color2}}
            color3 {{color3}}
            color4 {{color4}}
            color5 {{color5}}
            color6 {{color6}}
            color7 {{color7}}
            color8 {{color8}}
            color9 {{color9}}
            color10 {{color10}}
            color11 {{color11}}
            color12 {{color12}}
            color13 {{color13}}
            color14 {{color14}}
            color15 {{color15}}
          '';
          # 2. Yazi
          xdg.configFile."wallust/templates/yazi-colors.tmpl".text = ''
            [manager]
            cwd = { fg = "{{color4}}" }
            hovered = { fg = "{{background}}", bg = "{{color4}}" }
            preview_hovered = { underline = true }
            border_symbol = "│"
            border_style = { fg = "{{color8}}" }
          '';

        };
    };
}
