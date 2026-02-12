using my.cars as my from '../db/car-schema';

service CarService {

  entity Owners       as projection on my.Owners;
  entity Cars         as projection on my.Cars;
  entity RegistrationDetails as projection on my.RegistrationDetails;
  entity Features     as projection on my.Features;
  entity CarFeatures  as projection on my.CarFeatures;
}
