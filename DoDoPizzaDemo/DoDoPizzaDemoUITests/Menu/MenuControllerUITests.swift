import XCTest

final class MenuControllerUITests: XCTestCase {
    
    var app: XCUIApplication!
    
    override func setUpWithError() throws {
        continueAfterFailure = false
        
        app = XCUIApplication()
        app.launch()
    }
    //Проверка загрузки глаавного экрана
    func test_menuScreen_isDisplayed() {
        
        let menuTableView = app.tables["menuTableView"]
        
        XCTAssertTrue(
            menuTableView.waitForExistence(timeout: 5)
        )
    }
    //Проверка наличия кнопки адреса
    func test_addressButton_isDisplayed() {
        
        let addressButton = app.buttons["addressButton"]
        
        XCTAssert(addressButton.exists)
    }
    //Проверка нажатия на кнопку адреса
    func test_addressButton_tap() {
        
        let addressButton = app.buttons["addressButton"]
        
        XCTAssertTrue(
            addressButton.waitForExistence(timeout: 5)
        )
        
        addressButton.tap()
    }
    //Проверяем загрузку продуктов
    func test_products_areDisplayed() {
        
        let menuTableView = app.tables["menuTableView"]
        
        XCTAssertTrue(
            menuTableView.waitForExistence(timeout: 5)
        )
        
        let firstProduct = app.cells["productCell_0"]
        
        XCTAssert(
            firstProduct.waitForExistence(timeout: 15),
            "Первый продукт не появился"
        )
    }
    //Проверка нажатия на первый проудкт
    func test_product_tap() {
        
        let firstProduct = app.cells["productCell_0"]
        
        XCTAssertTrue(
            firstProduct.waitForExistence(timeout: 15)
        )
        
        firstProduct.tap()
    }
    //Проверка добавления продукта в корзину
    func test_addProductToCart() {

        // Arrange
        let firstProduct = app.cells["productCell_0"]

        XCTAssertTrue(
            firstProduct.waitForExistence(timeout: 15),
            "Первый товар не найден"
        )

        // Act — открываем товар
        firstProduct.tap()

        let addButton = app.buttons["addButton"]

        XCTAssertTrue(
            addButton.waitForExistence(timeout: 5),
            "Кнопка добавления не найдена"
        )

        // Добавляем товар
        addButton.tap()

        // Экран деталей закроется автоматически через dismiss()

        // Assert — проверяем появление корзины
        let cartButton = app.buttons["cartButton"]

        XCTAssertTrue(
            cartButton.waitForExistence(timeout: 5),
            "После добавления товара корзина не появилась"
        )

        // Act — открываем корзину
        cartButton.tap()

        // Assert — проверяем, что корзина открылась
        let cartScreen = app.otherElements["cartScreen"]

        XCTAssertTrue(
            cartScreen.waitForExistence(timeout: 5),
            "Экран корзины не открылся"
        )
    }
    
    
}

