import Foundation
import SwiftData

@Observable
final class ProjectFormViewModel {
    var name: String = ""
    var projectDescription: String = ""
    var startDate: Date = Date()
    var endDate: Date = Date().addingTimeInterval(86400 * 7)
    var personInCharge: Employee?
    
    var projectToEdit: Project?
    var company: Company
    
    var isUpdating: Bool {
        projectToEdit != nil
    }
    
    init(company: Company, project: Project? = nil) {
        self.company = company
        if let project = project {
            self.projectToEdit = project
            self.name = project.name
            self.projectDescription = project.projectDescription
            self.startDate = project.startDate
            self.endDate = project.endDate
            self.personInCharge = project.personInCharge
        }
    }
    
    func save(context: ModelContext) {
        if let projectToEdit {
            projectToEdit.name = name
            projectToEdit.projectDescription = projectDescription
            projectToEdit.startDate = startDate
            projectToEdit.endDate = endDate
            projectToEdit.personInCharge = personInCharge
        } else {
            let newProject = Project(name: name, projectDescription: projectDescription, startDate: startDate, endDate: endDate)
            newProject.company = company
            newProject.personInCharge = personInCharge
            context.insert(newProject)
        }
    }
}
