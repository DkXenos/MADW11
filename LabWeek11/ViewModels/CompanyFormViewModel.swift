import Foundation
import SwiftData

@Observable
final class CompanyFormViewModel {
    var name: String = ""
    var location: String = ""
    var companyToEdit: Company?
    
    var isUpdating: Bool {
        companyToEdit != nil
    }
    
    init(company: Company? = nil) {
        if let company = company {
            self.companyToEdit = company
            self.name = company.name
            self.location = company.location
        }
    }
    
    func save(context: ModelContext) {
        if let companyToEdit {
            companyToEdit.name = name
            companyToEdit.location = location
        } else {
            let newCompany = Company(name: name, location: location)
            context.insert(newCompany)
        }
    }
}
