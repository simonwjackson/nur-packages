# A package in the scale-preview fixture. It is not real: it builds an empty
# folder, so the README can be drawn with 20 entries.
{ runCommand }:
runCommand "pomo-1.3.0" {
  meta.description = "A pomodoro timer in your status bar";
  passthru.readme = {
    category = "tools";
    icon = "lucide/timer";
  };
} "mkdir $out"
