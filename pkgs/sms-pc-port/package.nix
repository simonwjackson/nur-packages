# sms-pc-port: the native PC port of Super Mario Sunshine (GMSE01), built from
# the pinned upstream source (./upstream.nix) with the patch series (./series)
# applied. The build follows upstream's own build.sh: SMS_ARCH=64, the Vulkan
# backend from its pinned tarballs, and no standalone copy, so no disc image
# enters the build. The game reads the disc image the user supplies at run time.
{
  lib,
  stdenv,
  fetchFromGitHub,
  fetchurl,
  linkFarm,
  cmake,
  gnumake,
  python3,
  SDL2,
  libGL,
  libglvnd,
  vulkan-loader,
  libx11,
  libxext,
  libxrandr,
  libxcursor,
  libxi,
  libxscrnsaver,
  libxfixes,
  libxkbcommon,
  wayland,
  libdecor,
  alsa-lib,
  libpulseaudio,
  pipewire,
  udev,
  libusb1,
}:
let
  upstream = import ./upstream.nix { inherit fetchFromGitHub; };
  # platform/gx/CMakeLists.txt downloads these at configure time. These are
  # the same files and SHA-256 sums, given through SMS_GX_VULKAN_DEPS.
  vulkanDeps = linkFarm "sms-pc-port-vulkan-deps" [
    {
      name = "vulkan-headers-1.3.296.tar.gz";
      path = fetchurl {
        url = "https://github.com/KhronosGroup/Vulkan-Headers/archive/refs/tags/v1.3.296.tar.gz";
        sha256 = "e204e0b3c19f622d197df945737f5db913d6621830999b8578d34e80a7c90585";
      };
    }
    {
      name = "volk-1.3.296.0.tar.gz";
      path = fetchurl {
        url = "https://github.com/zeux/volk/archive/refs/tags/vulkan-sdk-1.3.296.0.tar.gz";
        sha256 = "8ffd0e81e29688f4abaa39e598937160b098228f37503903b10d481d4862ab85";
      };
    }
    {
      name = "vma-3.1.0.tar.gz";
      path = fetchurl {
        url = "https://github.com/GPUOpen-LibrariesAndSDKs/VulkanMemoryAllocator/archive/refs/tags/v3.1.0.tar.gz";
        sha256 = "ae134ecc37c55634f108e926f85d5d887b670360e77cd107affaf3a9539595f2";
      };
    }
    {
      name = "glslang-15.0.0.tar.gz";
      path = fetchurl {
        url = "https://github.com/KhronosGroup/glslang/archive/refs/tags/15.0.0.tar.gz";
        sha256 = "c31c8c2e89af907507c0631273989526ee7d5cdf7df95ececd628fd7b811e064";
      };
    }
  ];
  # SDL loads its video, audio and input backends at run time. The game opens
  # GL, EGL and the Vulkan loader itself.
  runtimeDependencies = [
    libglvnd
    vulkan-loader
    libx11
    libxext
    libxrandr
    libxcursor
    libxi
    libxscrnsaver
    libxfixes
    libxkbcommon
    wayland
    libdecor
    alsa-lib
    libpulseaudio
    pipewire
    udev
    libusb1
  ];
in
stdenv.mkDerivation {
  pname = "sms-pc-port";
  inherit (upstream) version src;

  patches = import ./patches.nix { inherit lib; };

  nativeBuildInputs = [
    cmake
    gnumake
    python3
  ];
  buildInputs = runtimeDependencies ++ [
    SDL2
    libGL
  ];

  # Upstream's ext.cmake asks git for the commit (the window title and the
  # multiplayer build check). The fetched source has no .git, so give the
  # pinned upstream commit here.
  postPatch = ''
    substituteInPlace ext/ext.cmake \
      --replace-fail 'set(_sms_ext_commit "unknown")' 'set(_sms_ext_commit "${upstream.rev}")'
  '';

  dontUseCmakeConfigure = true;
  # build.sh's configure and build, for Linux with SMS_ARCH=64 and no disc.
  buildPhase = ''
    runHook preBuild
    cmake -S . -B build/linux-64 -DSMS_ARCH=64 -DSMS_GX_BUILD_TESTS=OFF -DSMS_BUNDLE_DISC= \
      -DSMS_GX_VULKAN_DEPS=${vulkanDeps} -DSMS_GAME_VERSION=${upstream.version}
    cmake --build build/linux-64 --target sms --parallel "$NIX_BUILD_CORES"
    runHook postBuild
  '';

  # Upstream's CMakeLists.txt passes -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=0 to
  # the game code (TMapObjTree::initMapObj passes snprintf a 0x100 size for a
  # 64-byte buffer). The Nix compiler wrapper adds -D_FORTIFY_SOURCE=3 after
  # those flags, and the game then stops with "buffer overflow detected" when
  # the first stage loads. Leave fortify out, as upstream does.
  hardeningDisable = [
    "fortify"
    "fortify3"
  ];

  installPhase = ''
    runHook preInstall
    share="$out/share/sms-pc-port"
    mkdir -p "$out/bin" "$share"
    install -m755 build/linux-64/sms "$out/bin/sms"
    # Read beside the game at run time: the radar's stage maps, and upstream's
    # default settings and key bindings.
    cp -r assets/maps "$share/maps"
    install -m644 settings.txt bindings.txt LICENSE "$share/"
    runHook postInstall
  '';
  # The default strip (-S) removes the debug info and keeps the symbol table
  # that upstream's crash report uses to name frames.

  passthru = {
    inherit upstream vulkanDeps runtimeDependencies;
    # The card picture in the top-level README. Read by scripts/update-readme;
    # see MAINTAINING.md.
    readme = {
      image = "https://github.com/user-attachments/assets/a182ba80-b8ec-4563-a531-9ec95ab55336";
      alt = "Delfino Plaza filling a 32:9 window";
    };
  };

  meta = {
    description = "Native PC port of Super Mario Sunshine, patched to fill any window and start in your latest save";
    longDescription = ''
      Builds the game engine only. It contains no game data: at run time it
      reads the models, textures, levels, music and movies from a disc image
      of the US release (GMSE01) that you supply.
    '';
    homepage = "https://github.com/chasem-dev/sms-pc-port";
    # The licenses upstream declares: MIT for sms-pc-port and its mod SDK
    # submodule, CC0-1.0 for the sms-english decompilation submodule.
    license = [
      lib.licenses.mit
      lib.licenses.cc0
    ];
    # Built and run on x86_64-linux only. Upstream also builds for aarch64,
    # but this series has not been tested there.
    platforms = [ "x86_64-linux" ];
    mainProgram = "sms";
  };
}
