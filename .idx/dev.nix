{ pkgs, ... }: {
  channel = "stable-23.11";
  packages = [
    pkgs.jdk17
    pkgs.android-tools
  ];
  idx = {
    extensions = [
      "muhammad-sammy.android-f-droid"
    ];
    previews = {
      enable = true;
      previews = {
        android = {
          command = [ "./gradlew" ":app:assembleGithubDebug" "--no-daemon" ];
          manager = "android";
        };
      };
    };
  };
}