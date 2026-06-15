

import SwiftUI

struct MacroDayView: View {
    @State var macro: DailyMacro
    var body: some View {
        HStack{
            VStack(alignment: .leading){
                Text(macro.date.monthAndDay)
                    .font(.title2)
                Text(macro.date.time)
                
            }
            .frame(width: 80, alignment: .leading)
            
            
            Spacer()
            
            HStack{
                VStack(spacing: 4){
                    Text("Carbs")
                        .font(.caption).bold()
                        .foregroundColor(Color(red: 0.0, green: 0.72, blue: 0.66))
                    Text("\(macro.carbs) g")
                        .font(.subheadline)
                }
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color(red: 0.0, green: 0.72, blue: 0.66).opacity(0.08))
                )

                Spacer()

                VStack(spacing: 4){
                    Text("Fats")
                        .font(.caption).bold()
                        .foregroundColor(Color(red: 1.0, green: 0.55, blue: 0.0))
                    Text("\(macro.fats) g")
                        .font(.subheadline)
                }
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color(red: 1.0, green: 0.55, blue: 0.0).opacity(0.08))
                )

                Spacer()

                VStack(spacing: 4){
                    Text("Protein")
                        .font(.caption).bold()
                        .foregroundColor(Color(red: 0.45, green: 0.25, blue: 0.85))
                    Text("\(macro.proteins) g")
                        .font(.subheadline)
                }
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color(red: 0.45, green: 0.25, blue: 0.85).opacity(0.08))
                )
                
                //Spacer()
            }
            Spacer()
        }

    }
}

#Preview {
    MacroDayView(macro: DailyMacro(date: .now, carbs: 123, fats: 34, proteins: 66))
}
