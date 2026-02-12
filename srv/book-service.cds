using my.books as my from '../db/book-schema';

service BookService {

  entity Books as projection on my.Books;

  /* Unbound */
  action addSampleBook() returns Books;
  function totalBooks() returns Integer;

  /* Bound */
   entity BooksExp as projection on my.Books actions {
    action applyDiscount(percent : Integer) returns BooksExp;
    function isExpensive() returns Boolean;
  };
}