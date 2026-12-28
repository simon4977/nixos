{
  flake.modules.homeManager.pi =
    {
      pkgs,
      lib,
      link,
      ...
    }:
    let
      jsonFormat = pkgs.formats.json { };
      pi = pkgs.symlinkJoin {
        name = "pi-coding-agent";
        paths = [ pkgs.pi-coding-agent ];
        nativeBuildInputs = [ pkgs.makeWrapper ];
        postBuild = ''
          wrapProgram $out/bin/pi \
            --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ pkgs.alsa-lib ]}
        '';
      };
    in
    {
      home.packages = [
        pi
        pkgs.nodejs
        pkgs.ffmpeg
      ];

      home.file.".pi/agent/settings.json".source = jsonFormat.generate "pi-settings.json" {
        lastChangelogVersion = "1.10.0";
        defaultProvider = "openrouter";
        defaultModel = "~z-ai/glm-flash-latest";
        packages = [
          "npm:@earendil-works/pi-voice"
          "npm:pi-subagents"
          "npm:pi-web-access"
          "npm:pi-vimify"
        ];
        quietStartup = true;
        collapseChangelog = true;
        fullscreenExitOutput = "resume-hint";
        editorPaddingX = 1;
      };

      home.file.".pi/agent/extensions".source = link "config/pi/extensions";
    };
}
