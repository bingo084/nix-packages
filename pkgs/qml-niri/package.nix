{
  cmake,
  fetchFromGitHub,
  qt6,
  stdenv,
}:
stdenv.mkDerivation (finalAttrs: {
  pname = "qml-niri";
  version = "0.4.0";

  src = fetchFromGitHub {
    owner = "imiric";
    repo = "qml-niri";
    tag = "v${finalAttrs.version}";
    hash = "sha256-JZ6jLkTw3axRE7dp5DTj9WRfj8Zx4l9ZRzhHhXXakrk=";
  };

  nativeBuildInputs = [ cmake ];
  buildInputs = [ qt6.qtbase qt6.qtdeclarative ];
  dontWrapQtApps = true;
  cmakeFlags = [ "-DQML_INSTALL_DIR=${placeholder "out"}/${qt6.qtbase.qtQmlPrefix}" ];
})
