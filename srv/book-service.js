const cds = require("@sap/cds");

module.exports = srv => {
    const { Books, BooksExp } = srv.entities;

    srv.on('addSampleBook', async req => {
        const book = await cds.run(
            INSERT.into(Books).entries({
                title: 'MERN BOOK',
                price: 279
            })
        );

        return "Book Inserted into the DB";
    });

    srv.on('totalBooks', async () => {

        const result = await SELECT.one
            .from(Books)
            .columns`count(*) as total`;

        return `You have total ${result.total} books`;
    });

    srv.on('applyDiscount', BooksExp, async req => {

        const bookId = req.params[0].ID;
        const { percent } = req.data;

        await UPDATE(BooksExp)
            .set({ price: { '-=': percent } })
            .where({ ID: bookId });

        const updatedBook = await SELECT.one
            .from(BooksExp)
            .where({ ID: bookId });

        return updatedBook;
    });


    srv.on('isExpensive', BooksExp, async req => {

        const bookId = req.params[0].ID;

        const book = await SELECT.one
            .from(BooksExp)
            .where({ ID: bookId });

        return book.price > 1000;
    });

}