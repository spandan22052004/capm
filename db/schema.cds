namespace my.bookshop;

using { cuid } from '@sap/cds/common';


type Price    : Decimal(9,2);
type Quantity : Integer;

type BookStatus : String enum {
  LOW  = 'Low Stock';
  OK   = 'Sufficient Stock';
  OUT  = 'Out of Stock';
};


entity Authors : cuid {

  name : String(80) not null
    @assert.notNull;

  isFrom : String(80) not null
    @assert.notNull;

  renownedBooks : Composition of many RenownedBooks
    on renownedBooks.author = $self;
}


entity RenownedBooks : cuid {
  title  : String(100) not null
    @assert.notNull;

  author : Association to Authors not null;
}


entity Books : cuid {

  title : String(100) not null
    @assert.format: '^[A-Za-z0-9 ._-]+$';

  stock : Integer not null
    @assert.range: [0, 10000];

  price : Price not null
    @assert.range: [1, 100000];

  quantity : Quantity not null
    @assert.range: [1, 1000];

  author : Association to Authors ;

  sellingPrice : Price = price * quantity;

  status : BookStatus =
    case
      when stock = 0  then 'OUT'
      when stock < 10 then 'LOW'
      else                 'OK'
    end;
}
