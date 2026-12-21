import Foundation

protocol MyAddressesServiceProtocol {
    func getAddresses() throws -> [Address]
    func addAddresses(_ address: Address) throws
    func deleteAddress(id: UUID) throws
    func updateAddress(_ address: Address) throws
}

final class MyAddressesService: MyAddressesServiceProtocol {
    // MARK: - Dependencies
    private let userDefaultService: UserDefaultServiceProtocol
    // MARK: - Properties
    private let key = "savedAddresses"
    // MARK: - Initialization
    init(userDefaultService: UserDefaultServiceProtocol) {
        self.userDefaultService = userDefaultService
    }
}
    // MARK: - Public Methods
    extension MyAddressesService {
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



