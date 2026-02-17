namespace my.employee;

using { cuid } from '@sap/cds/common';

entity Employees {

  key ID : Integer;

  ![Employee Name] : String(100);

  ![Email Address] : String(100);

  ![Joining Date]  : Date;

  ![Is Active]     : Boolean default true;

};


entity ![Company Manager] : cuid{
  Name : String(50);
  ![Number of Employees]: Integer;
}
