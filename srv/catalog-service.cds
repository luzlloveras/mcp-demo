using products.demo as db from '../db/schema';

service CatalogService {
  entity Categories as projection on db.Categories;
  entity Products   as projection on db.Products;
  entity Orders     as projection on db.Orders;
}
