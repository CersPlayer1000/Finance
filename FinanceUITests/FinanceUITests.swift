import XCTest

final class FinanceUITests: XCTestCase {

    override func setUpWithError() throws {
        continueAfterFailure = false
    }

    override func tearDownWithError() throws {
    }

    @MainActor
    func testExample() throws {
        let app = XCUIApplication()
        app.launch()
        
        app.tabBars.buttons["Saldo"].tap()
        XCTAssertTrue(app.staticTexts["Saldo: R$ 1000.00"].exists)
        
        app.tabBars.buttons["Transferir"].tap()
        app.textFields["Valor (ex.: 100.00)"].tap()
        app.textFields["Valor (ex.: 100.00)"].typeText("50")
        app.textFields["Conta destino"].tap()
        app.textFields["Conta destino"].typeText("654321")
        app.buttons["Transferir"].tap()
        XCTAssertTrue(app.staticTexts["Transferência realizada com sucesso!"].exists)
    }
}
