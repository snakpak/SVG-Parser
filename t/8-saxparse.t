#!/usr/bin/perl -w
use strict;
use Test::More;

BEGIN {
    eval { require XML::SAX };
    if ($INC{'XML/SAX.pm'}) { plan tests => 3 }
    else { plan skip_all => 'XML::SAX not installed' }
}

eval { use SVG::Parser::SAX };
ok(1);

my $xml;
{
    push @ARGV,"t/in/svg.xml";
    local $/=undef;
    $xml=<>;
}

my $parser=new SVG::Parser::SAX;
ok(defined $parser);

my $svg=$parser->parse($xml);
ok(defined $svg);
