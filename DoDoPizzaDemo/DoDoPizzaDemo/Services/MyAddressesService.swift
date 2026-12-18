import Foundation

final class MyAddressesService {
    
    private let userDefaultService = UserDefaultService()
    
    private let key = "savedAddresses"
    
    
    func getAddresses() throws -> [Address] {
        return try userDefaultService.load([Address].self, forKey: key) ?? []
    }
    
    func addAddresses(_ address: Address) throws {
        var addresses = try getAddresses()
        
        if address.type != .other {
            addresses.removeAll { $0.type == address.type }
        }
        
        if addresses.contains(address) {
            return
        } else {
            addresses.append(address)
            
            try userDefaultService.save(addresses, forKey: key)
        }
    }
    
    func deleteAddress(id: UUID) throws {
        var addresses = try getAddresses()
        addresses.removeAll { $0.id == id }
        try userDefaultService.save(addresses, forKey: key)
    }
    
    func updateAddress(_ address: Address) throws {
        var addresses = try getAddresses()
        
        guard let index = addresses.firstIndex(where: { $0.id == address.id})
                else { return }
        
        addresses[index] = address
        
        try userDefaultService.save(addresses, forKey: key)
    }
}

