//
//  Untitled.swift
//  ToDoCohort10
//
//  Created by Robert Vinson on 7/30/26.
//


import SwiftUI

struct TaskRow: View {

    let index: Int
    @Binding var task: Task

    var estimatedLabel: String {
        let hrs = task.estimatedMinutes / 60
        let mins = task.estimatedMinutes % 60
        if hrs > 0 {
            return mins == 0 ? "\(hrs)hr" : "\(hrs)hr \(mins)min"
        } else {
            return "\(mins)min"
        }
    }

    var priorityColor: Color {
        switch task.priority.uppercased() {
        case "P1": return .red
        case "P2": return .orange
        case "P3": return .yellow
        default:   return .indigo
        }
    }

    var body: some View {
        VStack(spacing: 8) {
            // Top line
            HStack(spacing: 8) {
                if task.isDone {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundStyle(.green)
                        .font(.caption)
                } else {
                    Text("\(index)")
                        .font(.caption)
                        .foregroundStyle(.gray)
                        .frame(minWidth: 12)
                }

                Text(task.title)
                    .font(.body)
                    .foregroundStyle(.white)
                    .strikethrough(task.isDone)

                Spacer()

                Text(task.dayOfWeek)
                    .font(.caption)
                    .foregroundStyle(.gray)

                Text(task.priority)
                    .font(.caption2).bold()
                    .foregroundStyle(.white)
                    .padding(.horizontal, 6)
                    .padding(.vertical, 3)
                    .background(
                        RoundedRectangle(cornerRadius: 4)
                            .fill(priorityColor)
                    )
            }

            // Bottom line
            HStack {
                Text(estimatedLabel)
                    .font(.caption)
                    .foregroundStyle(.gray)

                Spacer()

                Text("00:00")
                    .font(.caption)
                    .foregroundStyle(.white)
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(white: 0.13))
        )
        .opacity(task.isDone ? 0.5 : 1.0)
        .animation(.easeInOut(duration: 0.25), value: task.isDone)
        .onTapGesture {
            withAnimation(.easeInOut(duration: 0.30)) {
                task.isDone.toggle()
            }
        }
    }
}

#Preview {
    VStack(spacing: 12) {
        TaskRow(index: 1, task: .constant(Task(title: "Design mockup", estimatedMinutes: 90, dayOfWeek: "Monday", priority: "P1", isDone: false)))
        TaskRow(index: 2, task: .constant(Task(title: "Write tests", estimatedMinutes: 30, dayOfWeek: "Tuesday", priority: "P2", isDone: true)))
    }
    .padding()
    .background(Color(.darkGray))
}
