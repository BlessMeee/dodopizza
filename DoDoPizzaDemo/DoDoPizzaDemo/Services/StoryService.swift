import Foundation

protocol StoryServiceProtocol {
    func fetchStories (completion: @escaping (Result<[Story], Error>) -> Void)
}

final class StoryService: StoryServiceProtocol {
    
    // MARK: - Properties
    private let url = URL(string: "http://localhost:3001/stories")!
}

    // MARK: - Public Methods
extension StoryService {
    func fetchStories (completion: @escaping (Result<[Story], Error>) -> Void) {
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            
            if let error = error {
                DispatchQueue.main.async {
                    completion(.failure(error))
                }
                return
            }
            
            guard let data = data else {
                DispatchQueue.main.async {
                    completion(.failure(URLError(.badServerResponse)))
                }
                return
            }
            do {
                let stories = try JSONDecoder().decode([Story].self, from: data)
                
                DispatchQueue.main.async {
                    completion(.success(stories))
                }
            } catch {
                DispatchQueue.main.async {
                    completion(.failure(error))
                }
            }
        }.resume()
        
    }
}

