import SwiftUI
import SwiftData

struct CompanyDetailView: View {
    let company: Company
    
    var body: some View {
        List {
            NavigationLink(destination: EmployeeListView(company: company)) {
                HStack {
                    Image(systemName: "person.3.fill")
                        .foregroundColor(.blue)
                        .frame(width: 30)
                    VStack(alignment: .leading) {
                        Text("Employees")
                            .font(.headline)
                        Text("\(company.employeeCount) items")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                .padding(.vertical, 8)
            }
            
            NavigationLink(destination: ProjectListView(company: company)) {
                HStack {
                    Image(systemName: "folder.fill")
                        .foregroundColor(.green)
                        .frame(width: 30)
                    VStack(alignment: .leading) {
                        Text("Projects")
                            .font(.headline)
                        Text("\(company.projects?.count ?? 0) items")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                .padding(.vertical, 8)
            }
        }
        .navigationTitle(company.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}
