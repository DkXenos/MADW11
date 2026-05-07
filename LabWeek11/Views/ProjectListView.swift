import SwiftUI
import SwiftData

struct ProjectListView: View {
    @Environment(\.modelContext) private var modelContext
    let company: Company
    
    @Query private var projects: [Project]
    
    @State private var showingForm = false
    @State private var projectToEdit: Project?
    
    init(company: Company) {
        self.company = company
        let companyName = company.name
        _projects = Query(
            filter: #Predicate<Project> { $0.company?.name == companyName },
            sort: \Project.endDate, order: .forward
        )
    }
    
    var body: some View {
        ScrollView {
            LazyVStack(spacing: 16) {
                ForEach(projects) { project in
                    ProjectCardView(project: project)
                        .contextMenu {
                            Button {
                                projectToEdit = project
                            } label: {
                                Label("Update", systemImage: "pencil")
                            }
                            Button(role: .destructive) {
                                modelContext.delete(project)
                            } label: {
                                Label("Delete", systemImage: "trash")
                            }
                        }
                }
            }
            .padding()
        }
        .navigationTitle("Projects")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: { showingForm = true }) {
                    Image(systemName: "plus")
                }
            }
        }
        .sheet(isPresented: $showingForm) {
            ProjectFormView(company: company)
        }
        .sheet(item: $projectToEdit) { project in
            ProjectFormView(company: company, project: project)
        }
    }
}
