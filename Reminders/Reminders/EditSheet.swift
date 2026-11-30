//
//  EditSheet.swift
//  Reminders
//
//  Created by Andrew Cameron on 11/29/26.
//

import SwiftUI

struct EditSheet: View {
    @Binding var title: String
    @Binding var selectedColor: Color
    
    var body: some View {
        VStack(spacing: 20) {
            HStack {
                Image(systemName: "list.bullet.circle.fill")
                TextField("edit title...", text: $title)
                    .font(.title2)
            }
            
            ColorChooser(selectedColor: $selectedColor)
            
            Spacer()
        }
        .foregroundStyle(selectedColor)
        .padding()
    }
}

#Preview {
    @Previewable @State var title: String = "Reminders"
    @Previewable @State var selectedColor: Color = .red
    
    EditSheet(title: $title, selectedColor: $selectedColor)
        .preferredColorScheme(.dark)
}
