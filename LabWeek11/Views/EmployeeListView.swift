import SwiftUI
import SwiftData

struct EmployeeListView: View {
    @Environment(\.modelContext) private var modelContext
    let company: Company
    
    @Query private var employees: [Employee]
    
    @State private var showingForm = false
    @State private var employeeToEdit: Employee?
    
    init(company: Company) {
        self.company = company
        let companyName = company.name
        _employees = Query(filter: #Predicate<Employee> { $0.company?.name == companyName }, sort: \Employee.name)
    }
    
    var body: some View {
        ScrollView {
            LazyVStack(spacing: 16) {
                ForEach(employees) { employee in
                    EmployeeCardView(employee: employee)
                        .contextMenu {
                            Button {
                                employeeToEdit = employee
                            } label: {
                                Label("Edit", systemImage: "pencil")
                            }
                            Button(role: .destructive) {
                                modelContext.delete(employee)
                            } label: {
                                Label("Delete", systemImage: "trash")
                            }
                        }
                }
            }
            .padding()
        }
        .navigationTitle("Employees")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: { showingForm = true }) {
                    Image(systemName: "plus")
                }
            }
        }
        .sheet(isPresented: $showingForm) {
            EmployeeFormView(company: company)
        }
        .sheet(item: $employeeToEdit) { employee in
            EmployeeFormView(company: company, employee: employee)
        }
    }
}
