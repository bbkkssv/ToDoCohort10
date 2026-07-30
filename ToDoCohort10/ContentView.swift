//
//  ContentView.swift
//  ToDoCohort10
//
//  Created by Robert Vinson on 7/30/26.
//

import SwiftUI

struct ContentView: View {

    @State private var newTaskTitle: String = ""

    @State private var tasks: [Task] = [
        Task(title: "Inspect fire rings at all sites",  estimatedMinutes: 60,  dayOfWeek: "Monday",    priority: "P1", isDone: false),
        Task(title: "Restock firewood supply",          estimatedMinutes: 45,  dayOfWeek: "Monday",    priority: "P2", isDone: false),
        Task(title: "Clean and sanitize restrooms",     estimatedMinutes: 90,  dayOfWeek: "Monday",    priority: "P1", isDone: false),
        Task(title: "Check water hookups for leaks",    estimatedMinutes: 30,  dayOfWeek: "Tuesday",   priority: "P2", isDone: false),
        Task(title: "Mow common areas and trails",      estimatedMinutes: 120, dayOfWeek: "Wednesday", priority: "P3", isDone: false),
        Task(title: "Post updated site map at entrance",estimatedMinutes: 20,  dayOfWeek: "Tuesday",   priority: "P3", isDone: false),
        Task(title: "Test emergency alert system",      estimatedMinutes: 15,  dayOfWeek: "Monday",    priority: "P1", isDone: true),
        Task(title: "Confirm weekend reservations",     estimatedMinutes: 25,  dayOfWeek: "Monday",    priority: "P2", isDone: true)
    ]

    var activeIndices: [Int] {
        tasks.indices.filter { !tasks[$0].isDone }
    }

    var doneIndices: [Int] {
        tasks.indices.filter { tasks[$0].isDone }
    }

    var doneSummary: String {
        let total = doneIndices.reduce(0) { $0 + tasks[$1].estimatedMinutes }
        let hrs = total / 60
        let mins = total % 60
        if hrs > 0 { return mins == 0 ? "\(hrs)hr" : "\(hrs)hr \(mins)min" }
        return "\(mins)min"
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {

                    Text("Today")
                        .font(.largeTitle).bold()
                        .foregroundStyle(.white)
                        .padding(.horizontal)

                    ProgressHeader(tasks: tasks)

                    HStack {
                        TextField("New task...", text: $newTaskTitle)
                            .textFieldStyle(.roundedBorder)

                        Button("Add") {
                            withAnimation(.easeInOut) {
                                tasks.append(Task(title: newTaskTitle))
                            }
                            newTaskTitle = ""
                        }
                        .disabled(newTaskTitle.trimmingCharacters(in: .whitespaces).isEmpty)
                    }
                    .padding(.horizontal)

                    // Active tasks
                    LazyVStack(spacing: 12) {
                        ForEach(Array(activeIndices.enumerated()), id: \.element) { rowIndex, taskIndex in
                            TaskRow(index: rowIndex + 1, task: $tasks[taskIndex])
                                .transition(.move(edge: .bottom).combined(with: .opacity))
                        }
                    }
                    .padding(.horizontal)

                    // Add task button
                    Button {
                    } label: {
                        HStack {
                            Image(systemName: "plus")
                            Text("ADD TASK")
                        }
                        .font(.subheadline).bold()
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color(white: 0.2))
                        )
                    }
                    .padding(.horizontal)

                    // Done section
                    if !doneIndices.isEmpty {
                        HStack {
                            Text("Done")
                                .font(.headline)
                                .foregroundStyle(.white)
                            Text("· \(doneIndices.count) tasks · \(doneSummary)")
                                .font(.subheadline)
                                .foregroundStyle(.gray)
                        }
                        .padding(.horizontal)

                        LazyVStack(spacing: 12) {
                            ForEach(doneIndices, id: \.self) { taskIndex in
                                TaskRow(index: taskIndex + 1, task: $tasks[taskIndex])
                            }
                        }
                        .padding(.horizontal)
                    }
                }
                .padding(.vertical)
            }
            .background(Color(white: 0.08).ignoresSafeArea())
            #if os(iOS)
            .toolbar(.hidden, for: .navigationBar)
            #endif
        }
    }
}

#Preview {
    ContentView()
}
