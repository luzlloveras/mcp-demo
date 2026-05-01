namespace products.demo;

entity Categories {
  key ID          : UUID;
  name            : String(100);
  description     : String(255);
}

entity Products {
  key ID          : UUID;
  title           : String(100);
  description     : String(500);
  price           : Decimal(10,2);
  stock           : Integer;
  category        : Association to Categories;
}

entity Orders {
  key ID          : UUID;
  product         : Association to Products;
  quantity        : Integer;
  totalPrice      : Decimal(10,2);
  status          : String(20);
}
