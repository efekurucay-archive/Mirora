import SwiftUI

struct PaywallView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var selectedPlan: Plan = .yearly

    enum Plan { case yearly, monthly }

    var body: some View {
        DreamBackground(timeOfDay: .evening) {
            ZStack(alignment: .topTrailing) {
                BreathingOrb(size: 220, color: .mirViolet)
                    .offset(x: 60, y: -40)

                ScrollView {
                    VStack(alignment: .leading, spacing: 0) {
                        HStack {
                            Text("MIRORA ")
                                .font(.mirCaptionMedium)
                                .foregroundStyle(.mirViolet) +
                            Text("DERİN")
                                .font(.mirCaptionMedium)
                                .foregroundStyle(.mirViolet)
                                .bold()
                        }
                        .tracking(1.0)
                        .padding(.top, 80)

                        Text("Daha derin aynalar, sınırsız okumalar.")
                            .font(.mirLargeTitle)
                            .foregroundStyle(.mirPlum)
                            .tracking(-0.6)
                            .padding(.top, Spacing.sm)

                        Text("Üç okulu da aynı anda, sınırsız rüya ile kullan.")
                            .font(.mirSubhead)
                            .foregroundStyle(.mirPlum60)
                            .padding(.top, Spacing.xs)

                        comparisonCard
                            .padding(.top, Spacing.xl)

                        planOptions
                            .padding(.top, Spacing.lg)

                        PrimaryButton(title: "7 gün ücretsiz dene") {
                            // StoreKit purchase
                        }
                        .padding(.top, Spacing.lg)

                        Text("İstediğin zaman iptal edebilirsin. Yenilemeden 24 saat önce.")
                            .font(.mirCaption)
                            .foregroundStyle(.mirPlum40)
                            .multilineTextAlignment(.center)
                            .frame(maxWidth: .infinity)
                            .padding(.top, Spacing.sm)
                    }
                    .padding(.horizontal, Spacing.xl)
                    .padding(.bottom, Spacing.xxl)
                }

                Button { dismiss() } label: {
                    Image(systemName: "xmark")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundStyle(.mirPlum)
                        .frame(width: 36, height: 36)
                        .background(.ultraThinMaterial, in: Circle())
                }
                .padding(.top, 50)
                .padding(.trailing, Spacing.lg)
            }
        }
    }

    private var comparisonCard: some View {
        VStack(spacing: 0) {
            comparisonRow("Özellik", "Free", "Derin", isHeader: true)
            comparisonRow("Aylık rüya sayısı", "5", "∞")
            comparisonRow("Okul seçimi", "tek", "üç")
            comparisonRow("Örüntü analizi", "—", "✓")
            comparisonRow("Sembol geçmişi", "30 gün", "sınırsız")
            comparisonRow("Ses kaydı", "—", "✓")
        }
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))
    }

    private func comparisonRow(_ feature: String, _ free: String, _ premium: String, isHeader: Bool = false) -> some View {
        HStack {
            Text(feature)
                .font(isHeader ? .mirCaptionMedium : .mirFootnote)
                .foregroundStyle(isHeader ? .mirPlum40 : .mirPlum)
                .frame(maxWidth: .infinity, alignment: .leading)
            Text(free)
                .font(.mirFootnote)
                .foregroundStyle(.mirPlum40)
                .frame(width: 50)
            Text(premium)
                .font(.mirFootnote)
                .fontWeight(.medium)
                .foregroundStyle(.mirViolet)
                .frame(width: 60)
        }
        .padding(.horizontal, Spacing.md)
        .padding(.vertical, Spacing.sm)
    }

    private var planOptions: some View {
        VStack(spacing: Spacing.sm) {
            planCard(
                plan: .yearly,
                title: "Yıllık",
                price: "₺649",
                detail: "≈ ₺54/ay",
                badge: "%40 indirim"
            )
            planCard(
                plan: .monthly,
                title: "Aylık",
                price: "₺89",
                detail: "her ay",
                badge: nil
            )
        }
    }

    private func planCard(plan: Plan, title: String, price: String, detail: String, badge: String?) -> some View {
        Button { selectedPlan = plan } label: {
            HStack {
                Circle()
                    .stroke(selectedPlan == plan ? Color.mirViolet : Color.mirPlum20, lineWidth: 2)
                    .fill(selectedPlan == plan ? Color.mirViolet : .clear)
                    .frame(width: 20, height: 20)
                    .overlay {
                        if selectedPlan == plan {
                            Circle().fill(.white).frame(width: 7, height: 7)
                        }
                    }

                VStack(alignment: .leading, spacing: 2) {
                    HStack {
                        Text(title)
                            .font(.mirBody)
                            .fontWeight(.medium)
                            .foregroundStyle(.mirPlum)
                        if let badge {
                            Text(badge)
                                .font(.mirCaption)
                                .foregroundStyle(.mirViolet)
                                .padding(.horizontal, 6)
                                .padding(.vertical, 2)
                                .background(Color.mirViolet.opacity(0.1), in: .capsule)
                        }
                    }
                    Text(detail)
                        .font(.mirFootnote)
                        .foregroundStyle(.mirPlum60)
                }

                Spacer()

                Text(price)
                    .font(.mirHeadline)
                    .foregroundStyle(.mirPlum)
            }
            .padding(Spacing.md)
            .background(
                selectedPlan == plan ? Color.mirViolet.opacity(0.06) : .clear,
                in: RoundedRectangle(cornerRadius: 16)
            )
            .overlay {
                RoundedRectangle(cornerRadius: 16)
                    .stroke(selectedPlan == plan ? Color.mirViolet : Color.mirPlum08, lineWidth: selectedPlan == plan ? 1.5 : 1)
            }
        }
        .buttonStyle(.plain)
    }
}
