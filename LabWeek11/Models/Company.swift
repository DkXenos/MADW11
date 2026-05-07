import Foundation
import SwiftData

@Model
final class Company {
    var name: String
    var location: String
    
    @Relationship(deleteRule: .cascade, inverse: \Project.company)
    var projects: [Project]?
    
    @Relationship(deleteRule: .cascade, inverse: \Employee.company)
    var employees: [Employee]?
    
    var employeeCount: Int {
        employees?.count ?? 0
    }
    
    init(name: String, location: String) {
        self.name = name
        self.location = location
    }
}
