namespace java com.example.product
namespace py product_service
namespace cpp product

struct Product {
  1: i64 id,
  2: string name,
  3: string description,
  4: double price,
  5: string category,
  6: i32 quantity_available,
  7: bool is_active = true,
  8: string created_at,
  9: string updated_at
}