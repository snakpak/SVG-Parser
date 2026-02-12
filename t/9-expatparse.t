#!/usr/bin/perl -w
use strict;
use Test::More;

BEGIN {
    eval { require XML::Parser };
    if ($INC{'XML/Parser.pm'}) { plan tests => 3 }
    else { plan skip_all => 'XML::Parser not installed' }
}

eval { use SVG::Parser::Expat };
ok(1);

my $xml;
{
    push @ARGV,"t/in/svg.xml";
    local $/=undef;
    $xml=<>;
}

my $parser=new SVG::Parser::Expat;
ok(defined $parser);

my $svg=$parser->parse($xml);
ok(defined $svg);
