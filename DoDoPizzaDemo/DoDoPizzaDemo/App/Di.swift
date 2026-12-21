import Foundation

let di = Di()

final class Di {
    // MARK: - Dependencies

    let productService: ProductServiceProtocol
    let categoryService: CategoryServiceProtocol
    let promoService: PromoServiceProtocol
    let storyService: StoryServiceProtocol
    let geocodeService: GeocodeServiceProtocol
    let locationService: LocationServiceProtocol
    let userDefaultService: UserDefaultServiceProtocol
    let myAddressesService: MyAddressesServiceProtocol
    let cartManager: CartManagerProtocol
    
    // MARK: - Initialization
    init() {
        productService = ProductService()
        categoryService = CategoryService()
        promoService = PromoService()
        storyService = StoryService()
        geocodeService = GeocodeService()
        locationService = LocationService()
        userDefaultService = UserDefaultService()
        myAddressesService = MyAddressesService(userDefaultService: userDefaultService)
        cartManager = CartManager()
    }

}
