import SwiftUI
import SwiftData

struct CompanyFormView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    @State private var viewModel: CompanyFormViewModel
    
    init(company: Company? = nil) {
        _viewModel = State(initialValue: CompanyFormViewModel(company: company))
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Company Information") {
                    TextField("Company Name", text: $viewModel.name)
                    TextField("Company Address", text: $viewModel.location)
                }
            }
            .navigationTitle(viewModel.isUpdating ? "Edit Company" : "New Company")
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
                    .disabled(viewModel.name.isEmpty || viewModel.location.isEmpty)
                }
            }
        }
    }
    
    private func save() {
        viewModel.save(context: modelContext)
        dismiss()
    }
}
