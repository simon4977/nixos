{
  flake.modules.homeManager.pi =
    { pkgs, link, ... }:
    let
      jsonFormat = pkgs.formats.json { };
    in
    {
      home.packages = [
        pkgs.pi-coding-agent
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
