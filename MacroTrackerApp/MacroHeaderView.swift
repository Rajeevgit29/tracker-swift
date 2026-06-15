

import SwiftUI

struct MacroHeaderView: View {
    @Binding var carbs: Int
    @Binding var fats: Int
    @Binding var proteins: Int
    
    var body: some View {
        HStack{
            Spacer()
            
            VStack(spacing: 6){
                Image(systemName: "flame.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 50)
                    .foregroundColor(Color(red: 0.0, green: 0.72, blue: 0.66))

                Text("Carbs")
                    .font(.caption).bold()
                Text("\(carbs) g")
                    .font(.subheadline)
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 14)
                    .fill(Color(red: 0.0, green: 0.72, blue: 0.66).opacity(0.1))
            )

            Spacer()

            VStack(spacing: 6){
                Image(systemName: "drop.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 50)
                    .foregroundColor(Color(red: 1.0, green: 0.55, blue: 0.0))

                Text("Fats")
                    .font(.caption).bold()
                Text("\(fats) g")
                    .font(.subheadline)
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 14)
                    .fill(Color(red: 1.0, green: 0.55, blue: 0.0).opacity(0.1))
            )

            Spacer()

            VStack(spacing: 6){
                Image(systemName: "bolt.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 50)
                    .foregroundColor(Color(red: 0.45, green: 0.25, blue: 0.85))

                Text("Protein")
                    .font(.caption).bold()
                Text("\(proteins) g")
                    .font(.subheadline)
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 14)
                    .fill(Color(red: 0.45, green: 0.25, blue: 0.85).opacity(0.1))
            )
            
            Spacer()
        }
    }
}

#Preview {
    MacroHeaderView(carbs: .constant(18), fats: .constant(42), proteins: .constant(122))
}
