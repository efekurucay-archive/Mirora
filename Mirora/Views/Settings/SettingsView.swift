import SwiftUI
import SwiftData

struct SettingsView: View {
    @AppStorage("primaryFramework") private var primaryFramework = "jung"
    @AppStorage("biometricLock") private var biometricLock = false
    @AppStorage("morningReminder") private var morningReminder = true
    @AppStorage("weeklyInsight") private var weeklyInsight = false
    @Environment(\.modelContext) private var modelContext
    @Query private var dreams: [Dream]
    @State private var showPaywall = false
    @State private var showDeleteConfirm = false
    @State private var exportURL: URL?
    @State private var showShareSheet = false

    var body: some View {
        DreamBackground(timeOfDay: .morning) {
            ScrollView {
                VStack(spacing: Spacing.lg) {
                    profileHeader
                        .padding(.top, 58)

                    SettingsGroup(title: "Yorum tercihleri") {
                        frameworkPicker
                        SettingsRow(title: "Çoklu okul göster", subtitle: "Her rüyayı 3 okulla") {
                            Image(systemName: "lock.fill")
                                .foregroundStyle(.mirPlum40)
                        }
                    }

                    SettingsGroup(title: "Hatırlatıcı") {
                        SettingsRow(title: "Sabah hatırlatması", subtitle: "07:15") {
                            Toggle("", isOn: $morningReminder)
                                .tint(.mirViolet)
                                .onChange(of: morningReminder) { _, enabled in
                                    if enabled {
                                        Task {
                                            let granted = await NotificationService.shared.requestPermission()
                                            if granted {
                                                NotificationService.shared.scheduleMorningReminder()
                                            } else {
                                                morningReminder = false
                                            }
                                        }
                                    } else {
                                        NotificationService.shared.cancelAll()
                                    }
                                }
                        }
                        SettingsRow(title: "Haftalık içgörü özeti") {
                            Toggle("", isOn: $weeklyInsight)
                                .tint(.mirViolet)
                        }
                    }

                    SettingsGroup(title: "Gizlilik") {
                        SettingsRow(title: "Yerel şifreleme", subtitle: "Her zaman açık") {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundStyle(.mirTeal)
                        }
                        SettingsRow(title: "Biometric kilit", subtitle: "Face ID") {
                            Toggle("", isOn: $biometricLock)
                                .tint(.mirViolet)
                        }
                        Button { exportData() } label: {
                            SettingsRow(title: "Verilerimi indir", subtitle: ".json") {
                                Image(systemName: "chevron.right")
                                    .foregroundStyle(.mirPlum40)
                            }
                        }
                        .buttonStyle(.plain)

                        Button { showDeleteConfirm = true } label: {
                            SettingsRow(title: "Verilerimi sil") {
                                Image(systemName: "chevron.right")
                                    .foregroundStyle(.red)
                            }
                        }
                        .buttonStyle(.plain)
                    }

                    Text("Mirora · 1.0.0 · KVKK uyumlu.\nVerilerin yalnızca cihazında ve şifreli saklanır.")
                        .font(.mirCaption)
                        .foregroundStyle(.mirPlum40)
                        .multilineTextAlignment(.center)
                        .padding(.top, Spacing.md)
                }
                .padding(.horizontal, Spacing.lg)
                .padding(.bottom, 100)
            }
        }
        .sheet(isPresented: $showPaywall) {
            PaywallView()
        }
        .sheet(isPresented: $showShareSheet) {
            if let url = exportURL {
                ShareSheet(url: url)
            }
        }
        .alert("Verilerini silmek istiyor musun?", isPresented: $showDeleteConfirm) {
            Button("Sil", role: .destructive) { deleteAllData() }
            Button("Vazgeç", role: .cancel) { }
        } message: {
            Text("Tüm rüyalar, yorumlar ve semboller kalıcı olarak silinecek. Bu işlem geri alınamaz.")
        }
    }

    private var profileHeader: some View {
        VStack(spacing: Spacing.sm) {
            Circle()
                .fill(
                    LinearGradient(
                        colors: [.mirViolet, .mirTeal],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: 64, height: 64)
                .overlay {
                    Text("E")
                        .font(.mirHeadline)
                        .foregroundStyle(.white)
                }

            Text("Kullanıcı")
                .font(.mirBody)
                .fontWeight(.medium)
                .foregroundStyle(.mirPlum)

            Text("\(dreams.count) rüya · Free üye")
                .font(.mirFootnote)
                .foregroundStyle(.mirPlum60)
        }
    }

    private var frameworkPicker: some View {
        HStack(spacing: Spacing.sm) {
            Text("Birincil okul")
                .font(.mirSubhead)
                .foregroundStyle(.mirPlum)

            Spacer()

            HStack(spacing: Spacing.xs) {
                ForEach(Framework.allCases) { fw in
                    Button {
                        primaryFramework = fw.rawValue
                    } label: {
                        Text(fw.displayName)
                            .font(.mirCaption)
                            .foregroundStyle(primaryFramework == fw.rawValue ? .mirParchment : .mirPlum)
                            .padding(.horizontal, Spacing.sm)
                            .padding(.vertical, Spacing.xs)
                            .background(
                                primaryFramework == fw.rawValue ? fw.color : Color.mirPlum04,
                                in: .capsule
                            )
                    }
                }
            }
        }
        .padding(.vertical, Spacing.sm)
    }

    private func exportData() {
        guard let data = try? DataExporter(modelContext: modelContext).exportJSON() else { return }
        let tmpURL = FileManager.default.temporaryDirectory.appendingPathComponent("mirora-export.json")
        try? data.write(to: tmpURL)
        exportURL = tmpURL
        showShareSheet = true
    }

    private func deleteAllData() {
        try? DreamStore(modelContext: modelContext).deleteAllData()
    }
}

struct ShareSheet: UIViewControllerRepresentable {
    let url: URL

    func makeUIViewController(context: Context) -> UIActivityViewController {
        UIActivityViewController(activityItems: [url], applicationActivities: nil)
    }

    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}
