using my.employee as my from '../db/employee-schema';

service EmployeeService {

  entity Employees as projection on my.Employees;
  entity ![Company Manager] as projection on my.![Company Manager];

}
