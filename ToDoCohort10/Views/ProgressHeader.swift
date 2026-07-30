//
//  ProgressHeader.swift
//  ToDoCohort10
//
//  Created by Robert Vinson on 7/30/26.
//

import SwiftUI

struct ProgressHeader: View {
    let tasks: [Task]

    var doneCount: Int {
        tasks.filter { $0.isDone }.count
    }

    var remainingMinutes: Int {
        tasks.filter { !$0.isDone }.reduce(0) { $0 + $1.estimatedMinutes }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text("Est: \(remainingMinutes / 60)hrs \(remainingMinutes % 60)min")
                    .font(.subheadline)
                    .foregroundStyle(.white)
                Spacer()
                Text("\(doneCount)/\(tasks.count) DONE")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            ProgressView(
                value: Double(doneCount),
                total: tasks.isEmpty ? 1 : Double(tasks.count)
            )
            .tint(.green)
            .animation(.easeInOut, value: doneCount)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(white: 0.13))
        )
        .padding(.horizontal)
    }
}

#Preview {
    ZStack {
        Color(.darkGray).ignoresSafeArea()
        ProgressHeader(
            tasks: [
                Task(title: "Hello 1", isDone: true),
                Task(title: "Hello 2", isDone: true),
                Task(title: "Hello 3", isDone: false)
            ]
        )
    }
}
