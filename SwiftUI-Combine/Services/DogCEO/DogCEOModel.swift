import Foundation

struct DogCEO {
    struct Request: Codable {}
    
    struct Response: Codable {
        let message: String
        let status: String
        
        enum CodingKeys: String, CodingKey {
            case message = "message"
            case status = "status"
        }
    }
}
