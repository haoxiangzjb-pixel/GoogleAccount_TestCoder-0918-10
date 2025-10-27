namespace java com.example.product
namespace py product_service

struct Product {
  1: i64 id,
  2: string name,
  3: string description,
  4: double price,
  5: i32 quantity,
  6: string category,
  7: list<string> tags,
  8: bool isActive = true
}

// Example service that uses the Product struct
service ProductService {
  Product getProduct(1: i64 productId),
  list<Product> getProductsByCategory(1: string category),
  bool updateProduct(1: Product product),
  bool deleteProduct(1: i64 productId)
}