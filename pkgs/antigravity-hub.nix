{
  antigravity-hub,
  fetchurl,
}:

antigravity-hub.overrideAttrs (
  finalAttrs: prevAttrs: {
    version = "2.43.1";

    src = fetchurl {
      url = "https://storage.googleapis.com/antigravity-public/antigravity-hub/${finalAttrs.version}-${finalAttrs.passthru.buildId}/linux-x64/Antigravity.tar.gz";
      hash = "sha256-Ku1ZvFvoxQ32s7dQC6ebhz3M132AhgbofOVPGXHM5Eo=";
    };

    postFixup =
      builtins.replaceStrings
        [ "$out/share/antigravity/antigravity " ]
        [ "$out/share/antigravity/antigravity-app " ]
        prevAttrs.postFixup;

    passthru = prevAttrs.passthru // {
      buildId = "4643048328658944";
    };
  }
)
