import XCTest

final class MenuControllerUITests: XCTestCase {
    var app: XCUIApplication!
    
    override func setUpWithError() throws {
        continueAfterFailure = false
        app = XCUIApplication()
        app.launch()
    }
    
    func test_menuScreen_isDisplayed() {
        let menuTableView = app.tables["menuTableView"]
        XCTAssertTrue(menuTableView.waitForExistence(timeout: 5))
    }
    
    func test_addressButton_isDisplayed() {
        let addressButton = app.buttons["addressButton"]
        XCTAssertTrue(addressButton.waitForExistence(timeout: 5))
    }
    
    func test_addressButtonTap_opensAddressScreen() {
        let addressButton = app.buttons["addressButton"]
        let addressScreen = app.otherElements["addressFormViewController"]
        XCTAssert(addressButton.waitForExistence(timeout: 5))
        addressButton.tap()
        XCTAssert(addressScreen.waitForExistence(timeout: 5))
    }
    
    func test_products_areDisplayed() {
        let menuTableView = app.tables["menuTableView"]
        let product = menuTableView.cells["productCell_0"]
        XCTAssertTrue(product.waitForExistence(timeout: 5))
    }
}
