#! /usr/bin/perl -w
use strict;

die "usage:perl $0 <fasta.list[2col]> <length>\n" unless(2==@ARGV);

my (@tmp);
my $cutoff = $ARGV[1];

print "\tScaffold","\t" x 10,"Contig\n";
print "\tNumber\tLength\tGap\tAverageLength\tN50\tN90\tMaxLength\tMinLength\tGC Content(%)";
print "\t";
print "\tNumber\tLength\tAverageLength\tN50\tN90\tMaxLength\tMinLength\tGC Content(%)\n";
open LST,"$ARGV[0]" or die "$!\n";
while(<LST>){
    chomp;
    @tmp = split;
    print "$tmp[0]";
    my (@scaf,@contig) = ();
    open STAT,"/userdata/backup/userdata/songyq/Script/Assemb_script/cs $tmp[1] $cutoff | " or die "$!\n";
    while(<STAT>){
        chomp;
        next if(/Statistics/);
        next unless(/\:/);
        s/\%//g;
        @tmp = split;
        push @scaf,$tmp[-2];
        next if(/Gap/);
        push @contig,$tmp[-1];
    }
    close STAT;
    print "\t",(join "\t",@scaf),"\t\t",(join "\t",@contig);
    print "\n";
}
close LST;


