import Testing
import UIKit
@testable import DoDoPizzaDemo

@MainActor
struct MenuViewControllerNewTests {

    private let productService = MockProductService()
    private let categoryService = MockCategoryService()
    private let promoService = MockPromoService()
    private let storyService = MockStoryService()
    private let cartManager = MockCartManager()

    private func makeSUT() -> MenuViewController {
        MenuViewController(
            productService: productService,
            categoryService: categoryService,
            promoService: promoService,
            storyService: storyService,
            cartManager: cartManager
        )
    }

    // MARK: - Lifecycle

    @Test
    func test_viewDidLoad_fetchData() {

        // Arrange
        let sut = makeSUT()

        // Act
        sut.loadViewIfNeeded()

        // Assert
        #expect(productService.fetchProductsCalled)
        #expect(categoryService.fetchCategoryCalled)
        #expect(promoService.fetchPromoCalled)
        #expect(storyService.fetchStoryCalled)
    }

    // MARK: - TableView

    @Test
    func test_numberOfSections() {

        let sut = makeSUT()

        let result = sut.numberOfSections(in: UITableView())

        #expect(result == 4)
    }

    @Test
    func test_numberOfRows_emptyProducts() {

        let sut = makeSUT()

        sut.loadViewIfNeeded()

        let result = sut.tableView(
            UITableView(),
            numberOfRowsInSection: 3
        )

        #expect(result == 0)
    }

    // MARK: - Cart

    @Test
    func test_emptyCart_buttonIsHidden() throws {

        cartManager.totalPrice = 0
        let sut = makeSUT()

        sut.loadViewIfNeeded()

        let button = try getCartButton(from: sut)

        #expect(button.isHidden)
    }

    @Test
    func test_nonEmptyCart_buttonIsVisible() throws {

        cartManager.totalPrice = 500
        let sut = makeSUT()

        sut.loadViewIfNeeded()

        let button = try getCartButton(from: sut)

        #expect(!button.isHidden)
        #expect(button.configuration?.title == "500 ₽")
    }

    // MARK: - Helpers

    private func getCartButton(
        from sut: MenuViewController
    ) throws -> UIButton {

        try #require(
            sut.view.subviews
                .compactMap { $0 as? UIButton }
                .first {
                    $0.accessibilityIdentifier == "cartButton"
                }
        )
    }
}


