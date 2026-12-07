import Foundation

struct Address: Codable {
    let id: UUID
    let type: AddressType
    let city: String
    let street: String
    let house: String
    let apartment: String?
    let entrance: String?
    let floor: String?
    let intercom: String?
    let comment: String?
}

