namespace meli.demo;

entity Products {
  key ID     : UUID;
  title      : String(100);
  price      : Decimal(10,2);
  stock      : Integer;
  category   : String(50);
}

entity Orders {
  key ID       : UUID;
  product      : Association to Products;
  quantity     : Integer;
  totalPrice   : Decimal(10,2);
  status       : String(20);
}
