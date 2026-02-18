using my.bookshop as my from '../db/schema';

service BookStoreService {
  @requires: 'Read'
 entity Authors as projection on my.Authors;
  @requires: 'Read'
  entity RenownedBooks as projection on my.RenownedBooks;
   @requires: 'Read'
  entity Books as projection on my.Books;
};

 service UserService{
    @readonly
  entity Books   as projection on my.Books;

  @readonly
  entity Authors as projection on my.Authors;
}
