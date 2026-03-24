//
// TaskListView.swift
// Minist
//
// Created by Talal El Zeini on 2/16/25.
//

import SwiftUI

struct TaskListView: View {
    let filteredTasks: [Task]
    @ObservedObject var viewModel: ToDoListViewModel

    private var pinnedTasks: [Task] { filteredTasks.reversed().filter { $0.isPinned } }
    private var otherTasks:  [Task] { filteredTasks.reversed().filter { !$0.isPinned } }

    var body: some View {
        List {
            if !pinnedTasks.isEmpty {
                Section {
                    ForEach(pinnedTasks) { task in
                        TaskRowView(task: task, viewModel: viewModel)
                            .listRowBackground(Color.clear)
                            .listRowSeparator(.hidden)
                            .listRowInsets(EdgeInsets(top: 5, leading: 16, bottom: 5, trailing: 16))
                            .swipeActions(edge: .trailing) { swipeButtons(for: task) }
                    }
                } header: {
                    Text("PINNED")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                        .kerning(1.5)
                }
            }

            if !otherTasks.isEmpty {
                Section {
                    ForEach(otherTasks) { task in
                        TaskRowView(task: task, viewModel: viewModel)
                            .listRowBackground(Color.clear)
                            .listRowSeparator(.hidden)
                            .listRowInsets(EdgeInsets(top: 5, leading: 16, bottom: 5, trailing: 16))
                            .swipeActions(edge: .trailing) { swipeButtons(for: task) }
                    }
                } header: {
                    if !pinnedTasks.isEmpty {
                        Text("OTHER")
                            .font(.caption2)
                            .foregroundColor(.secondary)
                            .kerning(1.5)
                    }
                }
            }
        }
        .listStyle(.plain)
        .scrollContentBackground(.hidden)
        .alert(isPresented: $viewModel.showMaxPinsAlert) {
            Alert(
                title: Text("Limit Reached"),
                message: Text("You can only pin up to 3 tasks at a time."),
                dismissButton: .default(Text("OK"))
            )
        }
    }

    @ViewBuilder
    private func swipeButtons(for task: Task) -> some View {
        Button(role: .destructive) {
            viewModel.deleteTask(task)
        } label: {
            Label("", systemImage: "trash")
        }
        .tint(.red)

        Button {
            viewModel.pinTask(at: viewModel.tasks.firstIndex { $0.id == task.id } ?? 0)
        } label: {
            Label(task.isPinned ? "" : "",
                  systemImage: task.isPinned ? "pin.slash.fill" : "pin.fill")
        }
        .tint(task.isPinned ? .orange : .blue)
    }
}
