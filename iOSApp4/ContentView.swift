//
//  ContentView.swift
//  iOSApp4
//
//  Created by Rawan Ayman on 2026-07-05.
//

import SwiftUI

// Represents one study task.
struct StudyTask: Identifiable {
    let id = UUID()
    var title: String
    var completed: Bool = false
}

struct ContentView: View {

    // Stores all study tasks.
    @State private var tasks: [StudyTask] = []

    // Stores the text entered by the user.
    @State private var newTask = ""

    // Calculates completed tasks.
    var completedCount: Int {
        tasks.filter { $0.completed }.count
    }

    // Calculates progress for ProgressView.
    var progress: Double {
        guard !tasks.isEmpty else { return 0 }
        return Double(completedCount) / Double(tasks.count)
    }

    var body: some View {

        NavigationStack {

            VStack {

                Text("Study Planner")
                    .font(.largeTitle)
                    .bold()

                Text("Completed: \(completedCount) / \(tasks.count)")
                    .font(.headline)

                ProgressView(value: progress)
                    .padding()

                HStack {

                    TextField("New Task", text: $newTask)
                        .textFieldStyle(.roundedBorder)

                    Button("Add") {
                        addTask()
                    }
                    .buttonStyle(.borderedProminent)
                }
                .padding(.horizontal)

                List {

                    ForEach($tasks) { $task in

                        HStack {

                            Button {
                                task.completed.toggle()
                            } label: {

                                Image(systemName: task.completed ?
                                      "checkmark.circle.fill" :
                                      "circle")
                                    .foregroundStyle(task.completed ? .green : .gray)
                            }

                            Text(task.title)

                            Spacer()
                        }
                    }
                    .onDelete(perform: deleteTask)
                }

                Button("Clear Completed") {
                    clearCompleted()
                }
                .buttonStyle(.bordered)
                .padding()

            }
            .navigationTitle("iPad Planner")
        }
    }

    // Adds a new task.
    func addTask() {

        let text = newTask.trimmingCharacters(in: .whitespaces)

        guard !text.isEmpty else { return }

        tasks.append(StudyTask(title: text))

        newTask = ""
    }

    // Deletes selected tasks.
    func deleteTask(at offsets: IndexSet) {
        tasks.remove(atOffsets: offsets)
    }

    // Removes completed tasks.
    func clearCompleted() {
        tasks.removeAll { $0.completed }
    }
}

#Preview {
    ContentView()
}
