import Foundation

final class CartManager {
    static let shared = CartManager()
    
    var totalPrice: Int {
        return products.reduce(0) { $0 + $1.product.price * $1.quantity}
    }
    
    var totalCount: Int {
            return products.reduce(0) {
                $0 + $1.quantity
            }
        }
    
    private init() {}
    
    private(set) var products: [CartItem] = [] {
        didSet {
            NotificationCenter.default.post(
                       name: .cartUpdated,
                       object: nil
                   )
        }
    }
        
    
    
    
    func addProduct(_ item: CartItem) {
        products.append(item)
        

    }
    
    func deleteProduct(_ item: CartItem) {
        //products.remove(at: index)
        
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
