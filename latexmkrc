$pdf_mode = 5;
$xelatex = 'xelatex -interaction=nonstopmode -halt-on-error -file-line-error %O %S';
$lualatex = 'lualatex -interaction=nonstopmode -halt-on-error -file-line-error %O %S';
$pdflatex = $xelatex;
my $use_lua = grep { /\A-(?:lualatex|pdflualatex|pdflua)\z/ } @ARGV;
$out_dir = $use_lua ? '.dev/build-lua' : '.dev/build-xe';
$hash_calc_ignore_pattern{'luc'} = '^';
$out2_dir = '.';
