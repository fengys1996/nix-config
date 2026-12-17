{
  inputs.beautiful-rust = {
    url = "github:morganlinton/BeautifulRust";
    flake = false;
  };

  inputs.lark-skills = {
    url = "github:larksuite/cli";
    flake = false;
  };

  outputs = { beautiful-rust, lark-skills, ... }: {
    homeManagerModules.default = { lib, ... }:
      let
        groups = builtins.fromJSON (builtins.readFile ./enabled.json);
        enabled = lib.concatLists (builtins.attrValues groups);

        available = lib.attrsets.unionOfDisjoint upstreamSkills {
          software-design = ./software-design;
        };
        unknownSkills = lib.filter (name: !(builtins.hasAttr name available)) enabled;

        upstreamSkills = lib.attrsets.unionOfDisjoint (skillsFrom beautiful-rust) (skillsFrom lark-skills);

        skillsFrom = source:
          let
            dir = "${source}/skills";
            skillDirs = lib.filterAttrs (name: type:
              type == "directory" && builtins.pathExists "${dir}/${name}/SKILL.md"
            ) (builtins.readDir dir);
          in lib.mapAttrs (name: _: "${dir}/${name}") skillDirs;
      in
        assert lib.assertMsg (unknownSkills == [ ])
          "Unknown enabled agent skills: ${lib.concatStringsSep ", " unknownSkills}";
        {
          home.file = lib.listToAttrs (map (name:
            lib.nameValuePair ".agents/skills/${name}" {
              source = available.${name};
            }) enabled);
        };
  };
}
