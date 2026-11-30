//
//  ReminderFooter.swift
//  Reminders
//
//  Created by Andrew Cameron on 11/29/26.
//

import SwiftUI

struct ReminderFooter: View {
    @Binding var newReminder: String
    @Binding var items: [Reminder]
    let color: Color
    var body: some View {
        HStack {
            TextField("add a reminder...", text: $newReminder)
                .font(.system(size: 24))
                .foregroundStyle(color.opacity(0.6))
                .overlay(alignment: .bottom) {
                    Rectangle()
                        .frame(height: 2)
                        .foregroundStyle(color)
                }
                .padding()
            Button {
                if !newReminder.isEmpty {
                    items.append(Reminder(title: newReminder))
                    newReminder = ""
                }
            } label: {
                Image(systemName: "plus.circle.fill")
                        .font(.system(size: 24))
                        .foregroundStyle(color)
            }
        }
    }
}

#Preview {
    @Previewable @State var newReminder = ""
    @Previewable @State var items: [Reminder] = []
    ReminderFooter(newReminder: $newReminder, items: $items, color: .blue)
}

