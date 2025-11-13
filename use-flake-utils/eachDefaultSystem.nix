{

  eachDefaultSystem =
    let
      defaultSystems = [
        "aarch64-darwin"
        "aarch64-linux"
        "x85_64-darwin"
        "x85_64-linux"
      ];
      eachSystem =
        systems: f:
        let
          op =
            attrs: system:
            let
              ret = f system;
              op =
                attrs: key:
                attrs
                // {
                  ${key} = (attrs.${key} or { }) // {
                    ${system} = ret.${key};
                  };
                };
            in
            builtins.foldl' op attrs (builtins.attrNames ret);
        in
        builtins.foldl' op { } systems;

    in
    eachSystem defaultSystems;
}
