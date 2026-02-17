using { cuid, managed } from '@sap/cds/common';

namespace my.library;

entity Authors : cuid, managed {
    name        : String(100);
    email       : String(100);
    books       : Association to many Books on books.author = $self;
}

entity Books : cuid, managed {
    title       : String(200);
    stock       : Integer;
    price       : Decimal(9,2);
    author      : Association to Authors;
}

entity Orders : cuid, managed {
    book        : Association to Books;
    quantity    : Integer;
    totalAmount : Decimal(9,2);
}
