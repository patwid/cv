# Compiles the Typst CV in cv/ to a PDF: `nix build .#cv` gives result/cv.pdf.
{
  perSystem =
    { pkgs, ... }:
    {
      packages.cv =
        pkgs.runCommand "cv"
          {
            src = ../cv;
            nativeBuildInputs = [ pkgs.typst ];
          }
          ''
            mkdir -p $out
            # Only Typst's embedded fonts, so the PDF is the same on every machine.
            typst compile --ignore-system-fonts --root $src $src/cv.typ $out/cv.pdf
          '';
    };
}
