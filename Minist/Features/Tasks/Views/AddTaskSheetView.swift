//
//  AddTaskSheetView.swift
//  Minist
//
//  Created by Talal El Zeini on 9/1/24.
//

import SwiftUI

struct AddTaskSheetView: View {
    @Environment(\.dismiss) var dismiss
    @Binding var newTaskTitle: String
    let addTaskAction: () -> Void

    var body: some View {
        NavigationView {
            VStack(alignment: .leading, spacing: 24) {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Title")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    TextField("What needs to be done?", text: $newTaskTitle)
                        .font(.body)
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(10)
                        .submitLabel(.done)
                }
                .padding(.horizontal)

                Spacer()
            }
            .padding(.top, 24)
            .navigationTitle("New Task")
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarItems(
                leading: Button("Cancel") {
                    newTaskTitle = ""
                    dismiss()
                },
                trailing: Button("Add") {
                    addTaskAction()
                    dismiss()
                }
                .disabled(newTaskTitle.trimmingCharacters(in: .whitespaces).isEmpty)
                .fontWeight(.semibold)
            )
        }
    }
}
