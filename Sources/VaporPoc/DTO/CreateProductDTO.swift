import Vapor

// Content protocol allows automatic encoding/decoding to/from JSON
struct CreateProductDTO: Content {
    let name: String
    let price: Double
    let type: ProductType
}

struct CreateProductResponseDTO: Content {
    let id: Int
    let title: String
    let amount: Double
    let type: ProductType
    let createdAt: Date
}

