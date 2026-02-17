using my.company.HR as db from '../db/hr-schema';

service HRService {

  entity Employees as projection on db.Employees;

  /* VIEW DEFINED IN SERVICE */
  entity HighSalaryEmployees
  as select from db.Employees {
    empID,
    name,
    salary
  }
  where salary > 50000;


}
