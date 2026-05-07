import Foundation
import SwiftData

@Model
final class Project {
    var name: String
    var projectDescription: String
    var startDate: Date
    var endDate: Date
    
    var company: Company?
    var personInCharge: Employee?
    
    var status: String {
        Date() < endDate ? "Active" : "Completed"
    }
    
    init(name: String, projectDescription: String = "", startDate: Date, endDate: Date) {
        self.name = name
        self.projectDescription = projectDescription
        self.startDate = startDate
        self.endDate = endDate
    }
}
