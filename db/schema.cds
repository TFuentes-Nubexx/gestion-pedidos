namespace training.purchasing;

using { cuid, managed, Currency, 
        sap.common.CodeList, sap.common.Countries } 
    from '@sap/cds/common';



entity Suppliers : cuid, managed{
  name       : String(100) @mandatory;
  country    : Association to Countries @mandatory;
  vatNumber : String(20) @mandatory;
  email     : String(100);
  viesValidated : Boolean;
  viesValidatedAt : Timestamp;
  viesName : String(200);
}

entity OrderStatuses : CodeList{
    key code : String(1);
}

entity Orders : cuid, managed {
    orderNumber : Integer;
    supplier : Association to Suppliers @mandatory;
    orderDate : Date @mandatory;
    currency : Currency @mandatory;
    status : Association to OrderStatuses default 'D';
    totalAmount : Decimal(15,2);
    exchangeRate : Decimal(15,6);
    exchangeRateDate : Date;
    amountEUR : Decimal(15,2);
    notes : String(1000);
    items : Composition of many OrderItems on items.order = $self;
}

entity OrderItems : cuid, managed {
    order : Association to Orders;
    itemNumber : Integer;
    material : String(40) @mandatory;
    description : String(100);
    quantity : Decimal(15,3) @mandatory;
    unit : String(3) @mandatory;
    unitPrice : Decimal(15,2) @mandatory;
    amount : Decimal(15,2);
}
