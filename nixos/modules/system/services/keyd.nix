{...}: {
  services.keyd.keyboards.default = {
    ids = ["*"];

    settings = {
      main = {
        capslock = "overload(control, esc)";
        rightalt = "layer(rightalt)";
      };

      rightalt = {
        h = "left";
        j = "down";
        k = "up";
        l = "right";

        # home/end and page up/down
        u = "pageup";
        d = "pagedown";
        i = "home";
        o = "end";
      };
    };
  };
}
