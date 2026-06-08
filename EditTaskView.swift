import SwiftUI
import SwiftData

struct EditTaskView: View {

    @FocusState private var focus: Bool
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    @Bindable var task:Task

    var body: some View {

        NavigationStack {

            VStack {

                Label {
                    Text("What are we working on?")
                } icon: {
                    Image(systemName: "rectangle.and.pencil.and.ellipsis")
                    .foregroundColor(.blue)}
                .font(.title2)
                .padding(.horizontal)
                .frame(maxWidth: .infinity, alignment: .leading)


                TextField("Task", text: $task.taskName)
                    .padding()
                    .overlay(
                        RoundedRectangle(cornerRadius: 15)
                            .stroke(Color.gray, lineWidth: 0.5))
                    .padding()
                    .focused($focus)
                    .onAppear{
                        focus = true
                    }

                    Label {
                        Text("Edit your task")
                    } icon: {
                        Image(systemName: "timer")
                        .foregroundColor(.blue)}
                    .font(.title2)
                    .padding(.horizontal)
                    .frame(maxWidth: .infinity, alignment: .leading)


                DatePicker("Due Date", selection: $task.dueDate, in:Date()..., displayedComponents: .date)
                    .datePickerStyle(.graphical)
                        .padding()

                    Button("Save", systemImage: "square.and.arrow.down") {
                        try! modelContext.save()
                        dismiss()
                    }.buttonStyle(.bordered)
                    .disabled(task.taskName.isEmpty)
                    .disabled(task.dueDate.description.isEmpty)
            }
            .navigationTitle("Add New Task")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
        }
    }
}
