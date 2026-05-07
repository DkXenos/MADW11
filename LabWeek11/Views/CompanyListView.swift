import SwiftUI
import SwiftData

struct CompanyListView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \Company.name) private var companies: [Company]
    @State private var showingForm = false
    @State private var companyToEdit: Company?
    
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(spacing: 16) {
                    ForEach(companies) { company in
                        NavigationLink(destination: CompanyDetailView(company: company)) {
                            CompanyCardView(company: company)
                        }
                        .buttonStyle(PlainButtonStyle())
                        .contextMenu {
                            Button {
                                companyToEdit = company
                            } label: {
                                Label("Update", systemImage: "pencil")
                            }
                            Button(role: .destructive) {
                                modelContext.delete(company)
                            } label: {
                                Label("Delete", systemImage: "trash")
                            }
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("Companies")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { showingForm = true }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingForm) {
                CompanyFormView()
            }
            .sheet(item: $companyToEdit) { company in
                CompanyFormView(company: company)
            }
        }
    }
}
