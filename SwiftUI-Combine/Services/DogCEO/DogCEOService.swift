import Foundation
import Combine
import Alamofire

class DogCEOService {
    func getRandomDog() -> AnyPublisher<DogCEO.Response, Error> {
        AF.request("https://dog.ceo/api/breeds/image/random")
            .validate()
            .publishDecodable(type: DogCEO.Response.self)
            .value()
            .mapError { $0 }
            .eraseToAnyPublisher()
    }
}
