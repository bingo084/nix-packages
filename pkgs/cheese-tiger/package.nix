{
  fetchurl,
  patch,
  runCommand,
  unzip,
}: let
  version = "0.3.32";
  src = fetchurl {
    url = "https://github.com/viui798/viui-tiger-sentense/releases/download/v${version}/cheese-tiger-v${version}.zip";
    hash = "sha256-67g+zmaiYluitEoGg4ibt2N2j+RbpOrVJB9d4PAlxbY=";
  };
in
  runCommand "cheese-tiger-${version}" {
    inherit version src;
    nativeBuildInputs = [ patch unzip ];
  } ''
    unzip -q "$src"
    cd */
    patch -p1 < ${./cheese-correction.patch}
    patch -p1 < ${./cheese-phrases.patch}
    # Nixpkgs builds librime with Lua 5.2, which lacks floor division.
    substituteInPlace lua/charset_comment_filter.lua \
      --replace-fail '(lo + hi) // 2' 'math.floor((lo + hi) / 2)'
    substituteInPlace lua/tiger_sentence_pinyin_index.lua \
      --replace-fail '(low + high) // 2' 'math.floor((low + high) / 2)'
    substituteInPlace lua/input_statistics.lua \
      --replace-fail "local deviceType = '''" "local deviceType = '💻'"

    mkdir "$out"
    cp -r dicts lua models opencc rime.lua symbols.yaml core2022.* \
      tiger_full.* tiger_lookup.* tiger_sentence*.schema.yaml tiger_sentence.*.txt \
      tigress*.dict.yaml tigress.schema.yaml tigress.custom.yaml "$out/"
  ''
