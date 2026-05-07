import SwiftUI

struct CompanyCardView: View {
    let company: Company
    
    var activeProjectsCount: Int {
        company.projects?.filter { $0.status == "Active" }.count ?? 0
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(company.name)
                    .font(.headline)
                    .foregroundColor(.primary)
                Spacer()
                HStack(spacing: 4) {
                    Text("\(company.employeeCount)")
                    Image(systemName: "person.fill")
                }
                .font(.subheadline)
                .foregroundColor(.primary)
            }
            Text(company.location)
                .font(.subheadline)
                .foregroundColor(.secondary)
            Text("Active Project: \(activeProjectsCount)")
                .font(.footnote)
                .foregroundColor(.secondary)
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.05), radius: 5, x: 0, y: 2)
    }
}
