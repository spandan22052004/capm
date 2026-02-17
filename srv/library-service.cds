using my.library as db from '../db/library-schema';

service LibraryService {

    entity Authors as projection on db.Authors;
    entity Books   as projection on db.Books;
    entity Orders  as projection on db.Orders;

    action placeOrder(bookID: UUID, quantity: Integer) returns String;
    function innerJoinExample() returns many Books;
    function leftJoinExample() returns many Authors;
    function rightJoinExample() returns many Books;
    function fullJoinExample() returns many Books;
    function groupByExample() returns many Orders;
    function orderByExample() returns many Books;
    function revenueReport() returns many Orders;


}
