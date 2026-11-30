import Foundation

struct ProductOption: Decodable {
    let title: String
    let values: [String]
}

extension ProductOption: Equatable {
    static func == (lhs: ProductOption, rhs: ProductOption) -> Bool {
        return
            lhs.title == rhs.title &&
            lhs.values == rhs.values
    }
}

