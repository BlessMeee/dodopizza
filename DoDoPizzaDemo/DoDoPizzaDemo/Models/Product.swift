import Foundation

struct Product: Equatable, Decodable {
    let name: String
    let detail: String?
    let price: Int
    let image: String
    let options: [ProductOption]?
    let toppings: [ExtraComponent]?
}


