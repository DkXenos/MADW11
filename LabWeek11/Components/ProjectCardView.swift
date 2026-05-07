import SwiftUI

struct ProjectCardView: View {
    let project: Project
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(project.name)
                    .font(.headline)
                    .foregroundColor(.primary)
                Spacer()
                Text(project.status)
                    .font(.caption)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(project.status == "Active" ? Color.blue.opacity(0.1) : Color.green.opacity(0.1))
                    .foregroundColor(project.status == "Active" ? .blue : .green)
                    .clipShape(Capsule())
            }
            Text(project.projectDescription)
                .font(.caption)
                .foregroundColor(.secondary)
                .lineLimit(2)
            
            HStack {
                Image(systemName: "calendar")
                Text("\(project.startDate, format: .dateTime.day().month().year()) - \(project.endDate, format: .dateTime.day().month().year())")
            }
            .font(.caption2)
            .foregroundColor(.secondary)
            
            HStack {
                Image(systemName: "person.fill")
                Text(project.personInCharge?.name ?? "Unassigned")
            }
            .font(.caption2)
            .foregroundColor(.secondary)
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.05), radius: 5, x: 0, y: 2)
    }
}
