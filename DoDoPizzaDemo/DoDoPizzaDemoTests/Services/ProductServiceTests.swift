import Foundation
import Testing
@testable import DoDoPizzaDemo

@MainActor
struct ProductServiceTests {
    private func makeSUT(json: String = "[]") -> ProductService {
        let configuration = URLSessionConfiguration.ephemeral
        configuration.protocolClasses = [MockURLProtocol.self]
        configuration.httpAdditionalHeaders = [
            "X-Mock-JSON": Data(json.utf8).base64EncodedString()
                ]
        
        let session = URLSession(configuration: configuration)
        return ProductService(session: session)
    }
    
    @Test
    func fetchProducts_returnsEmptyArray() async {
        let sut = makeSUT()
        
        let result: Result<[Product], Error> = await withCheckedContinuation { continuation in
            sut.fetchProducts { response in
                continuation.resume(returning: response)
            }
        }
        switch result {
        case .success(let products): #expect(products.isEmpty)
        case .failure(let error): Issue.record("Неожиданная ошибка: \(error)")
        }
    }
    
    @Test
    func fetchProducts_returnsProducts() async {
        let sut = makeSUT(json: ProductFixtures.validJSON)
        //Act
        let result: Result<[Product], Error> = await withCheckedContinuation { continuation in
            sut.fetchProducts { response in
                continuation.resume(returning: response)
            }
        }
        switch result {
        case .success(let products):
            #expect(products.count == 1)
            #expect(products.first?.name == "Пепперони")
            #expect(products.first?.price == 599)
            #expect(products.first?.image == "")
            #expect(products.first?.detail == nil)
            #expect(products.first?.options == nil)
            #expect(products.first?.toppings == nil)
        case .failure(let error):
            Issue.record("Неожиданная ошибка: \(error)")
        }
    }
    
}

