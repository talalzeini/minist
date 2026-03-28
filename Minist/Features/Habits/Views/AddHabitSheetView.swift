//
//  AddHabitSheetView.swift
//  Minist
//
//  Created by Talal El Zeini on 9/1/24.
//

import SwiftUI

struct AddHabitSheetView: View {
    @Environment(\.dismiss) var dismiss
    @Binding var newHabitTitle: String
    let addHabitAction: () -> Void

    var body: some View {
        NavigationView {
            VStack(alignment: .leading, spacing: 24) {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Title")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    TextField("e.g. Morning run, Read 30 min…", text: $newHabitTitle)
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
            .navigationTitle("New Habit")
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarItems(
                leading: Button("Cancel") {
                    newHabitTitle = ""
                    dismiss()
                },
                trailing: Button("Add") {
                    addHabitAction()
                    dismiss()
                }
                .disabled(newHabitTitle.trimmingCharacters(in: .whitespaces).isEmpty)
                .fontWeight(.semibold)
            )
        }
    }
}
