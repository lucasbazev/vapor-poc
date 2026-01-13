import Vapor

struct ProductsController: RouteCollection {
    let store: InMemoryStore

    init(store: InMemoryStore) {
        self.store = store
    }

    func boot(routes: any RoutesBuilder) throws {
        let products = routes.grouped("products")

        products.get(":id", use: getProductHandler)
        products.get(use: getAllProductsHandler)
        products.post(use: createProductHandler)
        products.put(":id", use: updateProductHandler)
        products.delete(":id", use: deleteProductHandler)
    }

    func getAllProductsHandler(req: Request) async throws -> [Product] {
        return await store.getAllProducts()
    }

    func getProductHandler(req: Request) async throws -> Product {
        guard let id = req.parameters.get("id", as: Int.self) else {
            throw Abort(.badRequest, reason: "Invalid product ID.")
        }

        let product = try await store.getProduct(id: id)
        
        guard let existingProduct = product else {
            throw Abort(.notFound, reason: "Product not found.")
        }

        return existingProduct
    }

    func createProductHandler(req: Request) async throws -> Product {
        // .decode() validates and converts the incoming JSON into a CreateProductDTO instance
        let dto = try req.content.decode(CreateProductDTO.self)
        let product = Product(from: dto)

        guard let created = await store.addProduct(product: product) else {
            throw Abort(.internalServerError, reason: "Failed to create product.")
        }
        
        return created
    }

    func updateProductHandler(req: Request) async throws -> Product {
        guard let id = req.parameters.get("id", as: Int.self) else {
            throw Abort(.badRequest, reason: "Invalid product ID.")
        }
        
        let dto = try req.content.decode(CreateProductDTO.self)
        let newProduct = Product(from: dto)

        guard let updated = await store.updateProduct(id: id, newProduct: newProduct) else {
            throw Abort(.notFound)
        }
        
        return updated
    }

    func deleteProductHandler(req: Request) async throws -> HTTPStatus {
        guard let id = req.parameters.get("id", as: Int.self) else {
            throw Abort(.badRequest, reason: "Invalid product ID.")
        }

        let deleted = await store.deleteProduct(id: id)
                
        if deleted {
            return .ok
        } else {
            throw Abort(.notFound)
        }
    }
}

