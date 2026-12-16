#!/bin/tcsh -f
# Single-entry fixes for _index.md (keeps a backup in _index.md.bak)

set f = _index.md

if ( ! -f $f ) then
    echo "$f not found"
    exit 1
endif

sed -i.bak \
    -e 's/S\. Shekhar, Amir Karton/S. Shekhar, A. Karton/' \
    -e 's/Karton, R\. \(O[^R]*Reilly, B\. W\. Greatrex\)/Karton, R. J. \1/' \
    -e 's#jcc\.70198 "#jcc.70198"#' \
    -e 's/\. L\. Duong, N\. Tam/. L. V. Duong, N. Tam/' \
    -e 's/\*Molecules\*, 2023, 28/*Molecules*, 28/' \
    -e 's/\(25555[^0-9]*\)2570 /\125570 /' \
    -e 's/Graham de Ruiter/G. de Ruiter/' \
    -e 's/ab inito/ab initio/g' \
    -e 's/\*Carbon\*, 163 213/*Carbon*, 163, 213/' \
    -e 's/Panigrahia/Panigrahi/' \
    -e 's/nitride(g-C3N4)/nitride (g-C3N4)/' \
    -e 's/122, 35, 20186/122, 20186/' \
    -e 's/G\. R Flematti/G. R. Flematti/' \
    -e 's/J\. M\.L\. Martin/J. M. L. Martin/' \
    -e 's/alpha-Hydrogen/α-Hydrogen/' \
    -e 's/on the criegee/on the Criegee/' \
    -e 's/Borane-lewis/Borane-Lewis/' \
    -e 's/^\*<a/**<a/' \
    $f

echo "Changed lines:"
diff $f.bak $f | grep -c '^>'
diff $f.bak $f | grep '^>' | cut -c1-110
