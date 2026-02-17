namespace my.cars;

using { cuid, managed } from '@sap/cds/common';

/* Owner->cars (one to many composition)*/
entity Owners : cuid, managed {
  name : String(50) not null;
  city : String(50);

  cars : Composition of many Cars
    on cars.owner = $self;
}

/*car entity*/
entity Cars : cuid, managed {
  brand : String(40) not null;
  model : String(40) not null;
  price : Decimal(9,2);

  /* many - one association */
  owner : Association to Owners;

  /* 1 → 1 compos.. */
  registration : Composition of one RegistrationDetails;
 //   many to many comp.
   carFeatures : Association to many CarFeatures
    on carFeatures.car = $self;
}

/*reg. child of car */
entity RegistrationDetails : cuid {
  regNumber : String(20) not null;
  regDate   : Date;
}

/* Features(I)*/
entity Features : cuid,managed {
  name : String(30) not null;
}

/* m->m (joining) */
entity CarFeatures :cuid,managed {
  car     : Association to Cars;
  feature : Association to Features;
}
