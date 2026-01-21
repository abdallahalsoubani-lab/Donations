import SwiftUI

struct StatCard: View {
    let icon: String
    let value: String
    let label: String
    let iconColor: Color

    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 28))
                .foregroundColor(iconColor)
                .frame(width: 48, height: 48)
                .background(iconColor.opacity(0.1))
                .cornerRadius(12)

            VStack(spacing: 4) {
                Text(value)
                    .font(.system(size: 18, weight: .bold))
                    .foregroundColor(Color(red: 0, green: 0.2, blue: 0.4))

                Text(label)
                    .font(.system(size: 12, weight: .regular))
                    .foregroundColor(.gray)
            }
            .frame(maxWidth: .infinity)
        }
        .frame(maxWidth: .infinity)
        .padding(16)
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.05), radius: 4, x: 0, y: 2)
    }
}

#Preview {
    VStack(spacing: 12) {
        HStack(spacing: 12) {
            StatCard(icon: "heart.fill", value: "24", label: "حملة نشطة", iconColor: Color(red: 0, green: 0.667, blue: 0.667))
            StatCard(icon: "person.fill", value: "1,247", label: "مشروع نشط", iconColor: Color(red: 0.2, green: 0.8, blue: 0.8))
        }
        HStack(spacing: 12) {
            StatCard(icon: "clock.fill", value: "1.2M", label: "دينار مجموع", iconColor: Color(red: 0.8, green: 0.4, blue: 0.8))
            StatCard(icon: "checkmark.circle.fill", value: "3,421", label: "أسرة مستفيدة", iconColor: Color(red: 0.8, green: 0.6, blue: 0.2))
        }
    }
    .padding()
    .background(Color(red: 0.97, green: 0.99, blue: 0.99))
}
