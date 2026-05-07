import SwiftUI
import SwiftData

struct ProjectFormView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    @State private var viewModel: ProjectFormViewModel
    
    init(company: Company, project: Project? = nil) {
        _viewModel = State(initialValue: ProjectFormViewModel(company: company, project: project))
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Project Information") {
                    TextField("Project Name", text: $viewModel.name)
                    TextField("Enter project description...", text: $viewModel.projectDescription)
                }
                
                Section {
                    DatePicker("Start Date", selection: $viewModel.startDate, displayedComponents: .date)
                    DatePicker("End Date", selection: $viewModel.endDate, displayedComponents: .date)
                }
                
                Section("Person In Charge") {
                    Picker("Select Employee", selection: $viewModel.personInCharge) {
                        Text("None").tag(Employee?(nil))
                        ForEach(viewModel.company.employees ?? []) { employee in
                            Text(employee.name).tag(Employee?(employee))
                        }
                    }
                }
            }
            .navigationTitle(viewModel.isUpdating ? "Edit Project" : "New Project")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(action: { dismiss() }) {
                        Image(systemName: "xmark")
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button(action: save) {
                        Image(systemName: "checkmark")
                    }
                    .disabled(viewModel.name.isEmpty)
                }
            }
        }
    }
    
    private func save() {
        viewModel.save(context: modelContext)
        dismiss()
    }
}
