import SwiftUI
import SwiftData

struct EmployeeFormView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    @State private var viewModel: EmployeeFormViewModel
    
    init(company: Company, employee: Employee? = nil) {
        _viewModel = State(initialValue: EmployeeFormViewModel(company: company, employee: employee))
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Employee Information") {
                    TextField("Name", text: $viewModel.name)
                    TextField("Role", text: $viewModel.position)
                }
            }
            .navigationTitle(viewModel.isUpdating ? "Edit Employee" : "New Employee")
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
                    .disabled(viewModel.name.isEmpty || viewModel.position.isEmpty)
                }
            }
        }
    }
    
    private func save() {
        viewModel.save(context: modelContext)
        dismiss()
    }
}
