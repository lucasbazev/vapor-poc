import Vapor

func routes(_ app: Application) throws {
    let store = InMemoryStore()

    try app.register(collection: ProductsController(store: store))
}
