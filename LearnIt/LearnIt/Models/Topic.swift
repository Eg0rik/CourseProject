import Foundation

struct Topic: Decodable, Identifiable {
    let id: UUID
    var name: String
    var questions: [Question]
    
    static let testData: [Topic] = [
        
    ]
}

struct Question: Codable, Identifiable {
    let id: UUID
    let text: String
    let answers: [String]
    
    //if count > 1: need choose the right sequence
    //if count == 1: only one answer is right
    let rightAnswerIndexes: [Int]
}
