const cds = require('@sap/cds');

module.exports = srv => {

  const { Employees } = srv.entities;

  /* Before CREATE validation */
  srv.before('CREATE', 'Employees', (req) => {

    if (req.data.salary < 10000) {
      req.error(400, 'Salary too low');
    }

  });

  /* After READ example */
  srv.after('READ', 'Employees', data => {

    if (Array.isArray(data)) {
      data.forEach(emp => {
        emp.status = emp.isActive ? "Active" : "Inactive";
      });
    }

  });

};
