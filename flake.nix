{
  description = "LaTeX Template for Graduation Thesis in Japanese";
  inputs = {
    stable.url = "github:NixOS/nixpkgs/nixos-21.11";
    unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
    latex-writing-utils = {
      url = "github:shiromoL301/latex-writing-utils";
      flake = false;
    };
  };
  
  outputs = { self, stable, unstable, flake-utils, latex-writing-utils }:
    with flake-utils.lib; eachSystem allSystems (system:
      let
        pkgs = unstable.legacyPackages.${system};
        tex = pkgs.texlive.combined.scheme-full;
      in rec {
        packages = {
          document = pkgs.stdenvNoCC.mkDerivation rec {
            name = "graduation-thesis-ja";
            src = self;
            buildInputs = [ 
              pkgs.coreutils
              pkgs.python3
              pkgs.python3Packages.pillow
              pkgs.python3Packages.img2pdf
              tex
            ];
            shellHook = ''
              mkdir -p generated
              ln -snf ${latex-writing-utils}/src/png2pdf.py generated/png2pdf.py
            '';
            phases = ["unpackPhase" "buildPhase" "installPhase"];
            buildPhase = ''
              export PATH="${pkgs.lib.makeBinPath buildInputs}";
              mkdir -p .cache/texmf-var
              env TEXMFHOME=.cache TEXMFVAR=.cache/texmf-var \
                ptex2pdf -l -ot -shell-escape -kanji=utf8 -synctex=1 \
                -interaction=nonstopmode \
                main.tex
            '';
            installPhase = ''
              mkdir -p $out
              cp main.pdf $out/
            '';
          };
        };
        defaultPackage = packages.document;
    });
}