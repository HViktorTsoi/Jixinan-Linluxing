#!/usr/bin/perl
# SPDX-License-Identifier: MIT
# Create portable working copies. Source packages are opened read-only.
use strict;
use warnings;
use Cwd qw(abs_path);
use File::Basename qw(dirname basename);
use File::Copy qw(copy);
use File::Path qw(make_path);
use File::Find;
use File::Temp qw(tempdir);
my $root = dirname(abs_path($0));
opendir(my $dh, $root) or die "$root: $!\n";
my @names = sort grep { /^[0-9][0-9]_[A-Za-z0-9_]+\.logicx\z/ } readdir $dh;
closedir $dh;
die "Keep Prepare.command next to the original .logicx folders.\n" unless @names;
my $out = "$root/Ready";
die "Ready already exists. Move or rename it before making new copies.\n" if -e $out || -l $out;
my $tmp = tempdir('JXN-XXXXXX', DIR => $root, CLEANUP => 1);
for my $name (@names) {
    my $src = "$root/$name";
    my $to = "$tmp/$name";
    my $ref = "/Users/Shared/JXN/Logic/$name/Media/Samples";
    my $local = "$out/$name/Media/Samples";
    die "Use a shorter path for the Logic folder.\n" if length($local) >= 256;
    die "Expected an ordinary project folder.\n" if -l $src || !-d $src;
    find({ no_chdir => 1, wanted => sub {
        my $f = $File::Find::name;
        my $rel = substr($f, length($src));
        die "Unexpected symbolic link: $rel\n" if -l $f;
        if (-d $f) { make_path($to . $rel); return; }
        return if $rel eq '/Alternatives/000/ProjectData';
        return unless $rel =~ m{^/(?:Resources/ProjectInformation\.plist|Alternatives/000/(?:MetaData\.plist|DisplayState\.plist|DisplayStateArchive)|Media/Samples/[^/]+\.wav)\z};
        copy($f, $to . $rel) or die "Copy $rel: $!\n";
    }}, $src);
    my $pd = 'Alternatives/000/ProjectData';
    open my $in, '<:raw', "$src/$pd" or die "$name: $!\n";
    my $data = do { local $/; <$in> };
    close $in;
    my $old = pack('a256', $ref);
    my $new = pack('a256', $local);
    my $count = 0;
    my $start = 0;
    while ((my $p = index($data, $old, $start)) >= 0) {
        my $file = unpack('Z256', substr($data, $p+256, 256));
        my $size = unpack('V', substr($data, $p-48, 4));
        die "Missing sample: $name/$file\n" if $file =~ m{/} || !-f "$to/Media/Samples/$file" || -s "$to/Media/Samples/$file" != $size;
        substr($data, $p, 256, $new);
        $start = $p + 256;
        $count++;
    }
    die "Not an original download: $name\n" unless $count;
    open my $fh, '>:raw', "$to/$pd" or die "$name: $!\n";
    print {$fh} $data or die "$name: $!\n";
    close $fh or die "$name: $!\n";
    print "Ready: $name ($count references)\n";
}
rename($tmp, $out) or die "$out: $!\n";
print "Open the projects in $out\n";
