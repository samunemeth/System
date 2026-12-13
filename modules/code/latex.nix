# --- LaTeX ---

{
  config,
  pkgs,
  lib,
  globals,
  ...
}:
let

  # Create a derivation from the outlines that is included in the packages.
  latex-outlines = pkgs.stdenvNoCC.mkDerivation {
    pname = "latex-outlines";
    version = "1.0";
    src = ../../src/latex;
    outputs = [ "tex" "out" ];
    installPhase = ''
      mkdir -p $out
      mkdir -p $tex/tex/latex
      cp -r * $tex/tex/latex/
    '';
  };

  # Create a custom package bundle based on the basic scheme.
  custom-texlive = pkgs.texliveBasic.withPackages (
    ps: with ps; [

      # Technical packages.
      latexmk
      synctex

      # Math related packages.
      amsmath
      amsfonts
      pgfplots
      flagderiv

      # Packages for markdown.
      booktabs
      mdwtools

      # Languages and symbols.
      babel
      babel-hungarian
      wasysym
      wasy-type1

      # Bibliography management, references, and quoting.
      biblatex
      biber
      cleveref
      dirtytalk

      # Other packages.
      adjustbox
      pgf
      ragged2e
      hyperref
      xurl
      graphics
      listings
      lipsum

      # Include custom LaTeX outlines.
      latex-outlines

    ]
  );

in
{

  options.modules = {
    code.latex = lib.mkOption {
      type = lib.types.bool;
      default = false;
      example = true;
      description = ''
        Enables support for LaTeX.
        Includes formatter, Neovim plugin, markdown compilation,
        LaTeX packages, and custom outlines.
        Places outlines at expected location.
      '';
    };
  };

  config = lib.mkIf config.modules.code.latex {

    environment.systemPackages = with pkgs; [

      # LaTeX base and packages.
      custom-texlive

      rubber # Helper for LaTeX building.
      pandoc # For markdown to pdf and some other LaTeX based conversions.
      tex-fmt # LaTeX formatter.

    ];

  };
}
