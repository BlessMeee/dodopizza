import Foundation

protocol CartManagerProtocol {
    
    var totalPrice: Int { get }
    var totalCount: Int { get }
    var products: [CartItem] { get }
    
    func addProduct(_ item: CartItem)
    func deleteProduct(_ item: CartItem)
    func updateQuantity(at index: Int, quantity: Int)
}

final class CartManager: CartManagerProtocol {
    

    
    // MARK: - Properties
    var totalPrice: Int {
        return products.reduce(0) { $0 + $1.product.price * $1.quantity}
    }
    
    var totalCount: Int {
            return products.reduce(0) {
                $0 + $1.quantity
            }
        }
    
    private(set) var products: [CartItem] = [] {
        didSet {
            NotificationCenter.default.post(
                       name: .cartUpdated,
                       object: nil
                   )
        }
    }
    // MARK: - Initialization
    init() {}
}
    // MARK: - Public Methods
        
extension CartManager {
    func addProduct(_ item: CartItem) {
        products.append(item)
    }
    
    func deleteProduct(_ item: CartItem) {

        for (index, product) in products.enumerated() {
            
            if product == item {
                
                products.remove(at: index)
                return
            }
        }
    }
    
    func updateQuantity(at index: Int, quantity: Int) {
        guard products.indices.contains(index) else { return }
        
        if quantity == 0 {
            products.remove(at: index)
        } else {
            products[index].quantity = quantity
        }
    }
}
