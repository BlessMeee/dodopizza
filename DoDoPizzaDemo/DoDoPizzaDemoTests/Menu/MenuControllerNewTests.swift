import Testing
import UIKit
@testable import DoDoPizzaDemo

@MainActor
struct MenuControllerNewTests {
    
    private func makeSUT(
        productService: MockProductService = MockProductService(), categoryService: MockCategoryService = MockCategoryService(), promoService: MockPromoService = MockPromoService(), storyService: MockStoryService = MockStoryService(), cartManager: MockCartManager = MockCartManager()
    ) -> MenuViewController {
        return MenuViewController(productService: productService, categoryService: categoryService, promoService: promoService, storyService: storyService, cartManager: cartManager)
    }
    
    private func getCartButton(from sut: MenuViewController) throws -> UIButton {
        let cartButton = try #require(sut.view.subviews
            .compactMap { $0 as? UIButton }
            .first { $0.accessibilityIdentifier == "cartButton" })
        
        return cartButton
    }
    
    private func getTableView(from sut: MenuViewController) throws -> UITableView {
        return try #require(
            sut.view.subviews
            .compactMap { $0 as? UITableView }
                .first { $0.accessibilityIdentifier == "menuTableView"})
    }
    
    @Test
    func viewDidLoad_fetchProduct() {
        let productService = MockProductService()
        
        let sut = makeSUT(productService: productService)
        //Act
        sut.loadViewIfNeeded()
        //Assert
        #expect(productService.fetchProductsCalled)
    }
    
    @Test
    func viewDidLoad_fetchAllData() {
        let productService = MockProductService()
        let categoryService = MockCategoryService()
        let promoService = MockPromoService()
        let storyService = MockStoryService()
        
        let sut = MenuViewController(productService: productService, categoryService: categoryService, promoService: promoService, storyService: storyService, cartManager: MockCartManager())
        //Act
        sut.loadViewIfNeeded()
        //Assert
        #expect(productService.fetchProductsCalled)
        #expect(categoryService.fetchCategoryCalled)
        #expect(promoService.fetchPromoCalled)
        #expect(storyService.fetchStoryCalled)
    }
    
    @Test
    func emptyCart_buttonIsHidden() throws {
        //Arrange
        let cartManager = MockCartManager()
        cartManager.totalPrice = 0
        
        let sut = MenuViewController(productService: MockProductService(), categoryService: MockCategoryService(), promoService: MockPromoService(), storyService: MockStoryService(), cartManager: cartManager)
        //Act
        sut.loadViewIfNeeded()
        
        //Assert
        let cartButton = try #require(sut.view.subviews
            .compactMap { $0 as? UIButton }
            .first { $0.accessibilityIdentifier == "cartButton" })
        
        #expect(cartButton.isHidden)
    }
    
    @Test
    func notEmptyCart_buttonIsVisible() throws {
        let cartManager = MockCartManager()
        cartManager.totalPrice = 599
        
        let sut = MenuViewController(productService: MockProductService(), categoryService: MockCategoryService(), promoService: MockPromoService(), storyService: MockStoryService(), cartManager: cartManager)
        //Act
        sut.loadViewIfNeeded()
        //Assert
        let cartButton = try #require(sut.view.subviews
            .compactMap { $0 as? UIButton }
            .first { $0.accessibilityIdentifier == "cartButton"})
        #expect(cartButton.isHidden == false)
        #expect(cartButton.configuration?.title == "559 ₽")
    }
    
    @Test
    func numberOfsection_isFour() {
        let productService = MockProductService()
        let categoryService = MockCategoryService()
        let promoService = MockPromoService()
        let storyService = MockStoryService()
        let cartManager = MockCartManager()
        
        let sut = MenuViewController(productService: productService, categoryService: categoryService, promoService: promoService, storyService: storyService, cartManager: CartManager())
        
        let tableView = UITableView()
        //Act
        sut.loadViewIfNeeded()
        let sections = sut.numberOfSections(in: tableView)
        //Assert
        #expect(sections == 4)
    }
    
    @Test
    func emptyProducts_numberOfRowsisZero() {
        
        let sut = MenuViewController(productService: MockProductService(), categoryService: MockCategoryService(), promoService: MockPromoService(), storyService: MockStoryService(), cartManager: MockCartManager())
        
        let tableView = UITableView()
        //Act
        sut.loadViewIfNeeded()
        //Assert
        let rows = sut.tableView(tableView, numberOfRowsInSection: 3)
        
        #expect(rows == 0)
    }
    
    @Test (arguments: [0, 1, 2])
    func numberOfRows_isOne(section: Int) {
        
        let sut = MenuViewController(productService: MockProductService(), categoryService: MockCategoryService(), promoService: MockPromoService(), storyService: MockStoryService(), cartManager: MockCartManager())
        
        let tableView = UITableView()
        
        //Act
        sut.loadViewIfNeeded()
        
        let rows = sut.tableView(tableView, numberOfRowsInSection: section)
        //Assert
        #expect(rows == 1)
        
    }
    
    @Test(arguments: [(0, 1), (1, 1), (2, 1), (3, 0)])
    func numberOfRows(section: Int, expectedRows: Int) {
        
        let sut = MenuViewController(productService: MockProductService(), categoryService: MockCategoryService(), promoService: MockPromoService(), storyService: MockStoryService(), cartManager: MockCartManager())
        let tableView = UITableView()
        //Act
        sut.loadViewIfNeeded()
        //Assert
        let rows = sut.tableView(tableView, numberOfRowsInSection: section)
        
        #expect(rows == expectedRows)
    }
    
    @Test
    func loadedProducts_NumberOfRowsIsThree() {
        let productService = MockProductService()
        
        let product = Product(
                name: "Пепперони",
                detail: nil,
                price: 599,
                image: "",
                options: nil,
                toppings: nil
            )
        
        productService.products = [product, product, product]
        
        let sut = MenuViewController(productService: productService, categoryService: MockCategoryService(), promoService: MockPromoService(), storyService: MockStoryService(), cartManager: MockCartManager())
        let tableView = UITableView()
        //Act
        sut.loadViewIfNeeded()
        //Assert
        let rows = sut.tableView(tableView, numberOfRowsInSection: 3)
        
        #expect(rows == 3)
    }
    
    @Test
    func failedProducts_numberOfRowsIsZero() {
        let productService = MockProductService()
        productService.shouldReturnError = true
        
        let sut = MenuViewController(productService: productService, categoryService: MockCategoryService(), promoService: MockPromoService(), storyService: MockStoryService(), cartManager: MockCartManager())
        //Act
        sut.loadViewIfNeeded()
        //Assert
        
        let tableView = UITableView()
        
        let rows = sut.tableView(tableView, numberOfRowsInSection: 3)
        
        #expect(rows == 0)
    }
    
    @Test
    func storySection_returnStoryCell() throws {
        
        let sut = MenuViewController(productService: MockProductService(), categoryService: MockCategoryService(), promoService: MockPromoService(), storyService: MockStoryService(), cartManager: MockCartManager())
        //Act
        sut.loadViewIfNeeded()
        //Assert
        let tableView = try #require(
            sut.view.subviews
            .compactMap { $0 as? UITableView }
                .first { $0.accessibilityIdentifier == "menuTableView"}
        )
        let IndexPath = IndexPath(row: 0, section: 0)
        let cell = sut.tableView(tableView, cellForRowAt: IndexPath)
        
        #expect(cell is StoryCell)
    }
    
    @Test(arguments: [(0, StoryCell.self as UITableViewCell.Type),
                      (1, PromoCell.self as UITableViewCell.Type),
                      (2, CategoryCell.self as UITableViewCell.Type)])
    
    func section_returnsCorrectCell(section: Int, expectedType: UITableViewCell.Type) throws {
        
        let sut = MenuViewController(productService: MockProductService(), categoryService: MockCategoryService(), promoService: MockPromoService(), storyService: MockStoryService(), cartManager: MockCartManager())
        //Act
        sut.loadViewIfNeeded()
        //Assert
        let tableView = try #require (sut.view.subviews
            .compactMap { $0 as? UITableView }
            .first { $0.accessibilityIdentifier == "menuTableView"})
        
        let indexPath = IndexPath(row: 0, section: section)
        let cell = sut.tableView(tableView, cellForRowAt: indexPath)
        #expect(type(of: cell) == expectedType)
    }
    
    @Test
    func cartUpdated_buttonBecomesVisible() throws {
        let cartManager = MockCartManager()
        cartManager.totalPrice = 0
        
        let sut = MenuViewController(productService: MockProductService(), categoryService: MockCategoryService(), promoService: MockPromoService(), storyService: MockStoryService(), cartManager: cartManager)
        //Act
        sut.loadViewIfNeeded()
        //Assert
        let cartButton = try #require(sut.view.subviews
            .compactMap { $0 as? UIButton }
            .first {$0.accessibilityIdentifier == "cartButton"})
        
        #expect(cartButton.isHidden)
        
        cartManager.totalPrice = 599
        
        NotificationCenter.default.post(name: .cartUpdated, object: nil)
        
        #expect(cartButton.isHidden == false)
        #expect(cartButton.configuration?.title == "599 ₽")
    }
    
    @Test
    func cartUpdated_buttonBecomesHidden() throws {
        let cartManager = MockCartManager()
        
        cartManager.totalPrice = 599
        let sut = makeSUT(cartManager: cartManager)
        //Act
        sut.loadViewIfNeeded()
        //Assert
        let cartButton = try getCartButton(from: sut)
        
        #expect(!cartButton.isHidden)
        cartManager.totalPrice = 0
        NotificationCenter.default.post(name: .cartUpdated, object: nil)
        #expect(cartButton.isHidden)
        #expect(cartButton.configuration?.title == "0 ₽")
    }
    
    @Test
    func productSection_returnsProductCell() throws {
        let productService = MockProductService()
        let product = Product(
            name: "Пепперони",
            detail: nil,
            price: 599,
            image: "",
            options: nil,
            toppings: nil
        )

        productService.products = [product]
        
        let sut = makeSUT(productService:productService)
        //Act
        sut.loadViewIfNeeded()
        //Assert
        let tableView = try getTableView(from: sut)
        
        let indexPath = IndexPath(row: 0, section: 3)
        let cell = sut.tableView(tableView, cellForRowAt: indexPath)
        #expect(cell is ProductCell)
    }
}


