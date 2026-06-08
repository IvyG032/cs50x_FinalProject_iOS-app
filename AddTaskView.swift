import SwiftUI
import SwiftData

struct AddTaskView: View {

    @State private var taskName = ""
    @State private var dueDate = Date()
    @FocusState private var focus: Bool
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    @Query(sort: \Task.dueDate) var tasks: [Task]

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


                TextField("Task", text: $taskName)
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
                        Text("When is it due?")
                    } icon: {
                        Image(systemName: "timer")
                        .foregroundColor(.blue)}
                    .font(.title2)
                    .padding(.horizontal)
                    .frame(maxWidth: .infinity, alignment: .leading)


                DatePicker("Due Date", selection: $dueDate, in:Date()..., displayedComponents: .date)
                    .datePickerStyle(.graphical)
                        .padding()

                    Button("Save", systemImage: "square.and.arrow.down") {
                        let task = Task(id: UUID(), taskName: taskName, dueDate: dueDate)
                        modelContext.insert(task)
                        try! modelContext.save()
                        dismiss()
                    }.buttonStyle(.bordered)
                    .disabled(taskName.isEmpty)
                    .disabled(dueDate.description.isEmpty)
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

#Preview {
    AddTaskView()
}
