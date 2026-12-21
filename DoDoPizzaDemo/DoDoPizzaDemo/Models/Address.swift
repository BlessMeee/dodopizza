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

extension Address: Equatable {
    static func == (lhs: Address, rhs: Address) -> Bool {
        return
            lhs.type == rhs.type &&
            lhs.city == rhs.city &&
            lhs.street == rhs.street &&
            lhs.house == rhs.house &&
            lhs.entrance == rhs.entrance &&
            lhs.floor == rhs.floor &&
            lhs.apartment == rhs.apartment
    }
}
