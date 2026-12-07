import Foundation

struct GeocodedAddress {
    
    let city: String?
    let street: String?
    let house: String?
    
    var formattedAddress: String {
        [city, street, house].compactMap { $0 }.joined(separator: ", ")
    }
}

