$ENV{'TEXINPUTS'}='/compile/ldvtheme//:' . $ENV{'TEXINPUTS'};
$ENV{'TEXINPUTS'}='/compile/bibtex//:' . $ENV{'TEXINPUTS'}; 
$pdflatex = 'xelatex -interaction=nonstopmode -synctex=1 %O %S';