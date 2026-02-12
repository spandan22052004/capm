namespace my.books;


using {cuid} from '@sap/cds/common';

entity Books : cuid {
    title : String;
    price : Integer;
}


