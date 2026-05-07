import Foundation
import SwiftData

@Observable
final class EmployeeFormViewModel {
    var name: String = ""
    var position: String = ""
    var employeeToEdit: Employee?
    var company: Company
    
    var isUpdating: Bool {
        employeeToEdit != nil
    }
    
    init(company: Company, employee: Employee? = nil) {
        self.company = company
        if let employee = employee {
            self.employeeToEdit = employee
            self.name = employee.name
            self.position = employee.position
        }
    }
    
    func save(context: ModelContext) {
        if let employeeToEdit {
            employeeToEdit.name = name
            employeeToEdit.position = position
        } else {
            let newEmployee = Employee(name: name, position: position)
            newEmployee.company = company
            context.insert(newEmployee)
        }
    }
}
