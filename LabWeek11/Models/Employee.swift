import Foundation
import SwiftData

@Model
final class Employee {
    var name: String
    var position: String
    
    var company: Company?
    
    @Relationship(deleteRule: .nullify, inverse: \Project.personInCharge)
    var projects: [Project]?
    
    init(name: String, position: String) {
        self.name = name
        self.position = position
    }
}
