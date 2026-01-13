import Vapor

struct Product: Codable, Content, Identifiable {
    var id: Int
    var name: String
    var price: Double
    var type: ProductType
    var createdAt: Date

    init(from dto: CreateProductDTO) {
        self.id = Int.random(in: 1...1000)
        self.name = dto.name
        self.price = dto.price
        self.type = dto.type
        self.createdAt = Date()
    }
}

enum ProductType: String, Content, Codable {
    case book
    case electronics
    case clothing
}
