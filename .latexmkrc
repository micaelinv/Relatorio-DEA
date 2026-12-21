@default_files = ('main.tex');
$pdf_mode = 1;
$bibtex_use = 2;

add_cus_dep('aux', 'bbl', 0, 'run_bibtex');
sub run_bibtex {
    my $base = $_[0];
    system("bibtex \"$base\"");
}