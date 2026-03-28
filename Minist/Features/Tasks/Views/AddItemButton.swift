//
//  AddItemButton.swift
//  Minist
//
//  Created by Talal El Zeini on 3/15/26.
//

import SwiftUI

struct AddItemButton: View {

    @AppStorage("isDarkMode") private var isDarkMode: Bool = false
    @Binding var showingAddSheet: Bool

    var body: some View {
        VStack {
            Spacer()
            HStack {
                Spacer()
                Button(action: {
                    showingAddSheet = true
                }) {
                    Image(systemName: "plus")
                        .foregroundColor(isDarkMode ? .black : .white)
                        .font(.system(size: 24, weight: .bold))
                        .padding()
                        .background(Circle().fill(isDarkMode ? Color.white.opacity(0.9) : Color.black.opacity(0.9)))
                        .shadow(radius: 5)
                }
                .padding(.bottom, 30)
                .padding(.trailing, 20)
            }
        }
    }
}
