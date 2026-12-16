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
        enabled = [
          "software-design"

          "rust-best-practices"
          "rust-review"
          "rust-port"

          "lark-approval"
          "lark-apps"
          "lark-attendance"
          "lark-base"
          "lark-calendar"
          "lark-contact"
          "lark-doc"
          "lark-drive"
          "lark-event"
          "lark-im"
          "lark-mail"
          "lark-markdown"
          "lark-meeting"
          "lark-note"
          "lark-okr"
          "lark-openapi-explorer"
          "lark-shared"
          "lark-sheets"
          "lark-skill-maker"
          "lark-slides"
          "lark-task"
          "lark-whiteboard"
          "lark-wiki"
          "lark-workflow-meeting-summary"
          "lark-workflow-standup-report"
        ];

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
