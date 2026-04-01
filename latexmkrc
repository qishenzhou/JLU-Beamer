$ENV{'TEXINPUTS'}='/compile/jlutheme//:' . $ENV{'TEXINPUTS'};
$ENV{'TEXINPUTS'}='/compile/bibtex//:' . $ENV{'TEXINPUTS'}; 
$pdflatex = 'xelatex -interaction=nonstopmode -synctex=1 %O %S';

# Keep project root clean: put all build artifacts in .out/
$out_dir = '.out';
$aux_dir = '.out';