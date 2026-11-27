# The upstream source the patch series applies to: chasem-dev/sms-pc-port at
# main on 2026-11-22 ("Merge pull request #407 from
# chasem-dev/release/sdk-1.8.0"), with its two submodules (the sms-english
# decompilation at 967436b8 and the mod SDK at 50c3a2f1).
# scripts/push-ci and scripts/export-pr read owner, repo and rev from here.
{ fetchFromGitHub }:
rec {
  owner = "chasem-dev";
  repo = "sms-pc-port";
  rev = "62c83558b22fe6d131e34c421ee8961838a424ed";
  # The commit's date. Upstream's ext.cmake takes the version from git.
  version = "2026.11.22";
  src = fetchFromGitHub {
    inherit owner repo rev;
    fetchSubmodules = true;
    hash = "sha256-gk/7mCVFdpnPFLdxX20Ov/DYG98iVSaE9tKHpYwHGuc=";
  };
}
