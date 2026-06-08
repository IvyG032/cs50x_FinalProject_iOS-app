import SwiftUI
import SwiftData

struct HomeView: View {

    @State private var showingAddTask = false
    @State private var editTask: Task?
    @Query(sort: \Task.dueDate) var tasks: [Task]
    @Environment(\.modelContext) private var modelContext

    var body: some View {

        NavigationStack{

            List {
                ForEach(tasks) { task in
                    Label {
                        VStack(alignment: .leading) {
                            Text(task.taskName)
                            Text(task.dueDate, style: .date)
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                    } icon: {
                        Image(systemName: randomIcon())
                            .foregroundColor(.blue)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .contentShape(Rectangle())
                    .onTapGesture {
                        editTask = task
                    }
                }
                .onDelete{ indexSet in
                    for index in indexSet {
                        modelContext.delete(tasks[index])
                    }
                }
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Add", systemImage: "plus") {
                        showingAddTask = true
                    }
                }
            }
            .sheet(isPresented: $showingAddTask) { AddTaskView() }
            .sheet(item: $editTask) { task in
                EditTaskView(task: task)
            }
            .overlay{
                if tasks.isEmpty{
                    ContentUnavailableView(label: {
                        Label("What are we working on today?", systemImage: "figure.flexibility")
                    }, description: {
                        Text("Start adding tasks to see your list.")
                    }, actions:{
                        Button("Add", systemImage: "plus") {
                            showingAddTask = true
                        }
                        .sheet(isPresented: $showingAddTask){AddTaskView()}
                    }).font(.body)
                }
            }
        }
    }
}

#Preview{
    HomeView()
}
