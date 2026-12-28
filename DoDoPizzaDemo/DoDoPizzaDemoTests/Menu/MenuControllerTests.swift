import XCTest
import UIKit

@testable import DoDoPizzaDemo

enum MockError: Error {
    case networkError
}

final class MockProductService: ProductServiceProtocol {
    
    var shouldReturnError = false
    var products: [Product] = []
    var fetchProductsCalled = false
    var fetchRecommendationsCalled = false
    
    func fetchRecommendations(completion: @escaping (Result<[DoDoPizzaDemo.Product], any Error>) -> Void) {
        fetchRecommendationsCalled = true
        completion(.success([]))
    }
    
    func fetchProducts(completion: @escaping (Result<[Product], any Error>) -> Void) {
        fetchProductsCalled = true
        
        if shouldReturnError == true {
            completion(.failure(MockError.networkError))
        } else {
            completion(.success(products))
        }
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
    
    func test_viewDidLoad_fetchCategory() {
        let categoryService = MockCategoryService()
        
        let sut = MenuViewController(productService: MockProductService(), categoryService: categoryService, promoService: MockPromoService(), storyService: MockStoryService(), cartManager: MockCartManager())
        
    //Act
        sut.loadViewIfNeeded()
    //Assert
        XCTAssert(categoryService.fetchCategoryCalled)
    }
    
    func test_viewDidLoad_fetchPromo() {
        let promoService = MockPromoService()
        
        let sut = MenuViewController(productService: MockProductService(), categoryService: MockCategoryService(), promoService: promoService, storyService: MockStoryService(), cartManager: MockCartManager())
        //Act
        sut.loadViewIfNeeded()
        //Assert
        XCTAssert(promoService.fetchPromoCalled)
    }
    
    func test_viewDidLoad_fetchStory() {
        let storyService = MockStoryService()
        
        let sut = MenuViewController(productService: MockProductService(), categoryService: MockCategoryService(), promoService: MockPromoService(), storyService: storyService, cartManager: MockCartManager())
        //Act
        sut.loadViewIfNeeded()
        //Assert
        XCTAssert(storyService.fetchStoryCalled)
    }
    
    func test_emptyCart_buttonIsHidden() {
        let cartManager = MockCartManager()
        cartManager.totalPrice = 0
        
        let sut = MenuViewController(productService: MockProductService(), categoryService: MockCategoryService(), promoService: MockPromoService(), storyService: MockStoryService(), cartManager: cartManager)
        //Act
        sut.loadViewIfNeeded()
        //Assert
        let cartButton = sut.view.subviews
            .compactMap { $0 as? UIButton }
            .first { $0.accessibilityIdentifier == "cartButton" }
        
        XCTAssertNotNil(cartButton)
        XCTAssertEqual(cartButton?.isHidden, true)
    }
    
    func test_nonEmptyCart_buttonIsVisible() {
        //Arrange
        let cartManager = MockCartManager()
        cartManager.totalPrice = 599
        
        let sut = MenuViewController(productService: MockProductService(), categoryService: CategoryService(), promoService: MockPromoService(), storyService: MockStoryService(), cartManager: cartManager)
        //Act
        sut.loadViewIfNeeded()
        //Assert
        let cartButton = sut.view.subviews
            .compactMap { $0 as? UIButton }
            .first { $0.accessibilityIdentifier == "cartButton" }
        
        XCTAssertNotNil(cartButton)
        XCTAssertEqual(cartButton?.isHidden, false)
        XCTAssertEqual(cartButton?.configuration?.title, "599 ₽")
    }
    
}




