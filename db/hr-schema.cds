namespace my.company;

context HR {

  type Address {
    street  : String(100);
    city    : String(50);
    pincode : String(10);
  }

  type Skills : array of String(50);

  aspect AuditInfo {
    createdBy  : String;
    createdAt  : Timestamp;
  }

  entity Employees : AuditInfo {

    key empID  : Integer;

    name       : String(100) not null;

    email      : String(100) @assert.unique;

    salary     : Decimal(10,2) default 30000
                 @assert.range: [10000, 1000000];

    age        : Integer
                 @assert.range: [18, 60];

    address    : Address;

    skills     : Skills;

    isActive   : Boolean default true;
  }

}
