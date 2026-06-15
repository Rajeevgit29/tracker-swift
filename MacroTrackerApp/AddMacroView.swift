
import SwiftUI
import SwiftData

struct AddMacroView: View {
    @Environment(\.modelContext) var modelContext
    @State private var food = ""
    @State private var date = Date()
    
    @Query var macros: [Macro]
    @State private var isLoading = false
    @State private var errorMessage: String?

    var body: some View {
        VStack(spacing: 20) {
            Text("Log a Meal")
                .font(.title)
                .fontWeight(.bold)

            TextField("Describe what you ate...", text: $food)
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 15)
                        .stroke()
                )

            DatePicker("Date", selection: $date)

            if let error = errorMessage {
                Text(error)
                    .font(.caption)
                    .foregroundColor(.red)
            }

            Button{
                isLoading = true
                errorMessage = nil
                Task {
                    do {
                        let macro = try await NutritionAIService.shared.analyseMeal(food)
                        saveMacro(macro: macro, food: food, date: date)
                    } catch {
                        errorMessage = "Could not analyse meal. Check your API key."
                    }
                    isLoading = false
                }
            } label: {
                Group {
                    if isLoading {
                        ProgressView().tint(.white)
                    } else {
                        Text("Analyse & Save")
                    }
                }
                    .bold()
                    .frame(maxWidth: .infinity)
                    .padding()
                    .foregroundColor(Color(uiColor: .systemBackground))
                    .background(
                        RoundedRectangle(cornerRadius: 15)
                            .fill(Color(uiColor: .label))
                    )
                    .padding()
                    
                    .foregroundColor(Color(uiColor: .systemBackground))
            }
        }
        .padding(.horizontal)
    }
    
    private func saveMacro(macro: MacroModel, food: String, date: Date){
        let macroItem = Macro(food: food, createdAt: date, date: date, carbs: macro.carbs, fats: macro.fats, proteins: macro.proteins)
        modelContext.insert(macroItem)
        print(macros)
        //print(macros.first?.food)
    }
}

#Preview {
    AddMacroView()
}
