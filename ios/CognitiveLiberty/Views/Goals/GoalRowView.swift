import SwiftUI

struct GoalRowView: View {
    let goal: Goal
    let onTogglePrimary: () -> Void
    let onEdit: () -> Void
    let onDelete: () -> Void
    
    private var categoryColor: Color {
        switch goal.category {
        case .health, .mindfulness, .fitness: return Color.clEmerald
        case .career, .learning, .community: return Color.clCerulean
        case .creativity, .finance, .personalGrowth: return Color.clViolet
        case .spirituality, .adventure: return Color.clSunset
        case .home: return Color.clTeal
        case .relationships: return Color.clSunset
        case .general: return Color.clMarigold
        }
    }
    
    var body: some View {
        HStack(spacing: 14) {
            // Category Icon Badge
            Image(systemName: goal.category.symbolName)
                .font(.system(size: 18, weight: .semibold))
                .foregroundColor(categoryColor)
                .frame(width: 44, height: 44)
                .background(categoryColor.opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
            
            VStack(alignment: .leading, spacing: 4) {
                Text(goal.title)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(Color.clTextPrimary)
                    .lineLimit(2)

                if let details = goal.details, !details.isEmpty {
                    Text(details)
                        .font(.caption)
                        .foregroundColor(Color.clTextSecondary)
                        .lineLimit(2)
                }
                
                HStack(spacing: 6) {
                    Text(goal.category.rawValue)
                        .font(.caption2)
                        .fontWeight(.semibold)
                        .foregroundColor(categoryColor)
                        .padding(.horizontal, 7)
                        .padding(.vertical, 2)
                        .background(categoryColor.opacity(0.10))
                        .clipShape(Capsule())
                    
                    if goal.isPrimary {
                        HStack(spacing: 3) {
                            Image(systemName: "star.fill")
                                .font(.system(size: 8))
                            Text("Primary Focus")
                                .font(.caption2)
                                .fontWeight(.semibold)
                        }
                        .foregroundColor(Color.clMarigold)
                        .padding(.horizontal, 7)
                        .padding(.vertical, 2)
                        .background(Color.clMarigold.opacity(0.12))
                        .clipShape(Capsule())
                    }
                }
            }
            
            Spacer()
            
            HStack(spacing: 2) {
                Button(action: {
                    HapticManager.medium()
                    onTogglePrimary()
                }) {
                    Image(systemName: goal.isPrimary ? "star.fill" : "star")
                        .font(.system(size: 18))
                        .foregroundColor(goal.isPrimary ? Color.clMarigold : Color.clTextTertiary.opacity(0.6))
                        .frame(width: 36, height: 44)
                }
                .buttonStyle(.plain)
                .accessibilityLabel(goal.isPrimary ? "Primary focus goal" : "Make primary focus")

                Menu {
                    Button(action: onEdit) {
                        Label("Edit Goal", systemImage: "pencil")
                    }
                    if !goal.isPrimary {
                        Button(action: onTogglePrimary) {
                            Label("Make Primary Focus", systemImage: "star.fill")
                        }
                    }
                    Button(role: .destructive, action: onDelete) {
                        Label("Delete Goal", systemImage: "trash")
                    }
                } label: {
                    Image(systemName: "ellipsis")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(Color.clTextSecondary)
                        .frame(width: 32, height: 44)
                        .contentShape(Rectangle())
                }
                .accessibilityLabel("Goal actions")
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
        .background(Color.clSurface)
        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .stroke(goal.isPrimary ? Color.clMarigold.opacity(0.4) : Color.clBorder, lineWidth: goal.isPrimary ? 1.5 : 1)
        )
        .shadow(color: Color(red: 30/255, green: 25/255, blue: 20/255).opacity(0.04), radius: 10, x: 0, y: 3)
    }
}
