# Karthik Resume

A one-page, two asymmetric column resume template in XeTeX.

It is licensed under the GNU General Public License Version 3.

## Prerequisite
- Ensure following fonts are installed: \
`Helvetica`, `Helvetica Neue`, `Heiti`, `Font Awesome 7` (Free version)

## Install
- Install tinytex: \
  `curl -sSL "https://yihui.org/tinytex/install-bin-unix.sh" | sh`
- Add Required packages: \
  `tlmgr install textpos cite isodate titlesec substr xltxtra realscripts enumitem`

## Compile PDF
- `latexmk -xelatex -outdir=build karthik-resume.tex`
