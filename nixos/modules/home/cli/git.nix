{
  lib,
  osConfig,
  ...
}: let
  git = osConfig.git;
in {
  programs.git = {
    enable = true;

    signing = lib.mkIf (git.key != "") {
      format = "ssh";
      signByDefault = true;
      key = git.key;
    };

    settings = {
      user.name = git.username;
      user.email = git.email;
      init.defaultBranch = git.branch;

      # ssh everywhere
      url = lib.listToAttrs (map (host: {
        name = "ssh://git@${host}";
        value.insteadOf = "https://${host}";
      }) git.hosts);
    };
  };
}
