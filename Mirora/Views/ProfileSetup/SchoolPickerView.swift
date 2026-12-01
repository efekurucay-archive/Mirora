import SwiftUI

struct SchoolPickerView: View {
    @State private var selected: Framework = .jung
    var onComplete: (Framework) -> Void = { _ in }

    var body: some View {
        DreamBackground(timeOfDay: .morning) {
            VStack(alignment: .leading, spacing: 0) {
                Text("ADIM 2 / 3")
                    .font(.mirCaption)
                    .foregroundStyle(.mirPlum40)
                    .tracking(0.6)
                    .padding(.top, 64)

                Text("Hangi ayna ile bakalım?")
                    .font(.mirTitle)
                    .foregroundStyle(.mirPlum)
                    .padding(.top, Spacing.sm)

                Text("Seçtiğin okul yorumlarını şekillendirir. İstediğin zaman değiştirebilirsin.")
                    .font(.mirSubhead)
                    .foregroundStyle(.mirPlum60)
                    .padding(.top, Spacing.sm)

                VStack(spacing: Spacing.md) {
                    ForEach(Framework.allCases) { fw in
                        frameworkCard(fw)
                    }
                }
                .padding(.top, Spacing.xl)

                Spacer()

                PrimaryButton(title: "Devam") {
                    onComplete(selected)
                }
                .padding(.bottom, Spacing.xxl)
            }
            .padding(.horizontal, Spacing.lg)
        }
    }

    private func frameworkCard(_ fw: Framework) -> some View {
        Button {
            HapticsService.selection()
            selected = fw
        } label: {
            HStack(spacing: Spacing.md) {
                Circle()
                    .stroke(selected == fw ? fw.color : Color.mirPlum20, lineWidth: 2)
                    .fill(selected == fw ? fw.color : .clear)
                    .frame(width: 24, height: 24)
                    .overlay {
                        if selected == fw {
                            Circle().fill(.white).frame(width: 8, height: 8)
                        }
                    }

                VStack(alignment: .leading, spacing: 2) {
                    Text(fw.displayName)
                        .font(.mirBody)
                        .fontWeight(.medium)
                        .foregroundStyle(.mirPlum)
                    Text(fw.description)
                        .font(.mirFootnote)
                        .foregroundStyle(.mirPlum60)
                        .lineLimit(2)
                }
            }
            .padding(Spacing.md)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(selected == fw ? fw.color.opacity(0.06) : .clear)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(selected == fw ? fw.color : Color.mirPlum08, lineWidth: selected == fw ? 1.5 : 1)
            )
        }
        .buttonStyle(.plain)
    }
}
