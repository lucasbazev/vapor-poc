import Vapor

actor InMemoryStore {
    private var products: [Product] = Array<Product>()

    func addProduct(product: Product) -> Product? {
        self.products.append(product)
        return product
    }

    func getAllProducts() -> [Product] {
        return self.products
    }

    func getProduct(id: Int) throws -> Product?  {
        if let product = self.products.first(where: { $0.id == id }) {
            return product
        }
        
        return nil
    }

    func updateProduct(id: Int, newProduct: Product) -> Product? {
        if let index = self.products.firstIndex(where: { $0.id == id }) {
            self.products[index] = newProduct
            return newProduct
        }
        
        return nil
    }

    func deleteProduct(id: Int) -> Bool {
        if let index = self.products.firstIndex(where: { $0.id == id }) {
            self.products.remove(at: index)
            return true
        }
        return false
    }
}
