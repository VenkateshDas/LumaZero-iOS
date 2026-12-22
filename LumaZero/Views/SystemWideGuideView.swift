import SwiftUI
import UIKit

struct SystemWideGuideView: View {
    @Environment(\.dismiss) private var dismiss

    private let amber = Color(red: 1.0, green: 183/255, blue: 77/255)
    private let cardBg = Color(red: 24/255, green: 27/255, blue: 36/255)

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    Text("Because iOS sandboxes apps from drawing overlays over other apps, Apple provides a native system-wide sub-zero dimmer called Reduce White Point.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                    stepCard(
                        number: "1",
                        title: "Enable Reduce White Point",
                        detail: "Open Settings → Accessibility → Display & Text Size → Reduce White Point. Set intensity to 80–90%."
                    )

                    stepCard(
                        number: "2",
                        title: "Bind to Triple-Click or Action Button",
                        detail: "Go to Settings → Accessibility → Accessibility Shortcut → select Reduce White Point. Now triple-clicking the side button dims any app below 0%."
                    )

                    stepCard(
                        number: "3",
                        title: "Schedule Automatically at Sunset",
                        detail: "Open Apple Shortcuts → Automation → + → Time of Day (Sunset) → Set White Point (On) + Set Night Shift (On)."
                    )

                    Button {
                        if let url = URL(string: UIApplication.openSettingsURLString) {
                            UIApplication.shared.open(url)
                        }
                    } label: {
                        Label("Open iOS Settings", systemImage: "gear")
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 6)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(amber)
                    .foregroundStyle(.black)
                }
                .padding(20)
            }
            .background(Color(red: 13/255, green: 14/255, blue: 18/255).ignoresSafeArea())
            .navigationTitle("System-Wide Setup")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") { dismiss() }
                }
            }
        }
    }

    private func stepCard(number: String, title: String, detail: String) -> some View {
        HStack(alignment: .top, spacing: 14) {
            Text(number)
                .font(.subheadline.weight(.bold))
                .foregroundStyle(.black)
                .frame(width: 26, height: 26)
                .background(Circle().fill(amber))

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.subheadline.weight(.semibold))
                Text(detail)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(RoundedRectangle(cornerRadius: 20, style: .continuous).fill(cardBg))
    }
}
