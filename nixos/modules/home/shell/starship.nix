{
  programs.starship = {
    enable = true;
    enableNushellIntegration = true;
    settings = fromTOML (builtins.readFile ../../../dots/config/starship/starship.toml);
  };
}
