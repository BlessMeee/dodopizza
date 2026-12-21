import XCTest

@testable import DoDoPizzaDemo

final class MockProductService: ProductServiceProtocol {
    
    var fetchProductsCalled = false
    var fetchRecommendationsCalled = false
    
    func fetchRecommendations(completion: @escaping (Result<[DoDoPizzaDemo.Product], any Error>) -> Void) {
        fetchRecommendationsCalled = true
        completion(.success([]))
    }
    
    func fetchProducts(completion: @escaping (Result<[Product], any Error>) -> Void) {
        fetchProductsCalled = true
        completion(.success([]))
    }
}

final class MockCategoryService: CategoryServiceProtocol {
    
    var fetchCategoryCalled = false
    
    func fetchCategories(completion: @escaping (Result<[DoDoPizzaDemo.Category], any Error>) -> Void) {
        fetchCategoryCalled = true
        completion(.success([]))
    }
}

final class MockPromoService: PromoServiceProtocol {
    
    var fetchPromoCalled = false
    
    func fetchPromos(completion: @escaping (Result<[DoDoPizzaDemo.Promo], any Error>) -> Void) {
        fetchPromoCalled = true
        completion(.success([]))
    }
}

final class MockStoryService: StoryServiceProtocol {
    
    var fetchStoryCalled = false
    
    func fetchStories(completion: @escaping (Result<[DoDoPizzaDemo.Story], any Error>) -> Void) {
        fetchStoryCalled = true
        completion(.success([]))
    }
}

final class MockCartManager: CartManagerProtocol {
    var totalPrice: Int = 0
    var totalCount: Int = 0
    var products: [DoDoPizzaDemo.CartItem] = []
    
    func addProduct(_ item: DoDoPizzaDemo.CartItem) {
    }
    
    func deleteProduct(_ item: DoDoPizzaDemo.CartItem) {
    }
    
    func updateQuantity(at index: Int, quantity: Int) {
    }
    
    
}

final class MenuViewControllerTests: XCTestCase {
    func test_viewDidLoad_fetchProducts() {
        let productService = MockProductService()
        
        let sut = MenuViewController(productService: productService, categoryService: MockCategoryService(), promoService: MockPromoService(), storyService: MockStoryService(), cartManager: MockCartManager())
        //Act
        sut.loadViewIfNeeded()
        //Assert
        XCTAssertTrue(productService.fetchProductsCalled)
    }
    
    func test_viewDidLoad_fetchRecommendations() {
        
    }
}


