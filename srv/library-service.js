const cds = require('@sap/cds');

module.exports = srv => {

    const { Books, Orders, Authors } = srv.entities;

    srv.before('CREATE', 'Books', async (req) => {
        const { stock, price } = req.data;
 //kqmdlkqmd
        if (stock < 0) {
            req.error(400, 'Stock cannot be negative');
        }

        if (price <= 0) {
            req.error(400, 'Price must be greater than 0');
        }
    });


    srv.after('READ', 'Books', (data) => {

        // Add virtual property
        if (Array.isArray(data)) {
            data.forEach(book => {
                book.stockStatus = book.stock > 0 ? "Available" : "Out of Stock";
            });
        }
    });


    srv.on('DELETE', 'Books', async (req) => {

        const ID = req.params[0].ID;

        console.log("Deleting ID:", ID);
        // Checkinggggggg if book exists
        const book = await SELECT.one.from(Books).where({ ID });

        if (!book) {
            return req.error(404, "Book not found");
        }

        console.log("Deleting book:", book.title);

        return DELETE.from(Books).where({ ID });
    });



    srv.on('placeOrder', async (req) => {

        const { bookID, quantity } = req.data;

        const book = await SELECT.one.from(Books).where({ ID: bookID });

        if (!book) {
            return req.error(404, "Book not found");
        }

        if (book.stock < quantity) {
            return req.error(400, "Not enough stock");
        }

        const total = book.price * quantity;

        // reduce stock
        await UPDATE(Books)
            .set({ stock: book.stock - quantity })
            .where({ ID: bookID });

        // create order
        await INSERT.into(Orders).entries({
            book_ID: bookID,
            quantity: quantity,
            totalAmount: total
        });

        return "Order placed successfully!";
    });

    srv.on('innerJoinExample', async () => {

        return await SELECT
            .from('my.library.Orders as o')
            .join('my.library.Books as b')
            .on('o.book_ID = b.ID')
            .columns([
                'o.ID as orderID',
                'o.quantity',
                'o.totalAmount',
                'b.title',
                'b.price'
            ]);

    });

    srv.on('leftJoinExample', async (req) => {

        return await SELECT.from('my.library.Authors as A')
            .leftJoin('my.library.Books as B')
            .on('B.author_ID = A.ID')
            .columns([
                'A.name as authorName',
                'B.title as bookTitle'
            ]);

    });
    srv.on('rightJoinExample', async () => {

        return await SELECT
            .from('my.library.Books as B')   // swapped
            .rightJoin('my.library.Authors as A')
            .on('B.author_ID = A.ID')
            .columns([
                'A.name as authorName',
                'B.title as bookTitle'
            ]);

    });


    srv.on('fullJoinExample', async (req) => {

        return await cds.run(`
        SELECT
            A.name  AS authorName,
            B.title AS bookTitle
        FROM my_library_Authors A
        FULL OUTER JOIN my_library_Books B
        ON B.author_ID = A.ID
    `);
    })

    srv.on('groupByExample', async () => {

        return await SELECT.from(Orders)
            .columns(
                'book_ID',
                'quantity'
            )
            .groupBy('book_ID');

    });

    srv.on('orderByExample', async (req) => {

        return await SELECT.from(Books)
            .orderBy(
                { stock: 'asc' },
                { price: 'desc' }
            );

    });


    srv.on('revenueReport', async (req) => {

        return await SELECT.from('my.library.Orders as o')
            .join('my.library.Books as b')
            .on('o.book_ID = b.ID')
            .columns(
                'b.ID as book_ID',
                'sum(o.totalAmount) as revenue'
            )
            .groupBy('book_ID')
            .orderBy({ revenue: 'desc' });

    });

};
