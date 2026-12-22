import SwiftUI

struct ContentView: View {
    @EnvironmentObject private var store: DimmerStore
    @State private var showingReader = false
    @State private var showingSystemGuide = false

    private let bg = Color(red: 13/255, green: 14/255, blue: 18/255)
    private let cardBg = Color(red: 24/255, green: 27/255, blue: 36/255)
    private let amber = Color(red: 1.0, green: 183/255, blue: 77/255)
    private let warmOrange = Color(red: 1.0, green: 158/255, blue: 64/255)

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    heroPowerCard
                    controlsCard
                    presetsSection
                    toolsSection
                    safetyCard
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 12)
            }
            .background(bg.ignoresSafeArea())
            .navigationTitle("LumaZero")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    HStack(spacing: 6) {
                        Image(systemName: "moon.fill")
                            .foregroundStyle(amber)
                        Text("LumaZero")
                            .font(.headline.weight(.semibold))
                    }
                }
            }
            .sheet(isPresented: $showingReader) {
                NightReaderView()
                    .environmentObject(store)
            }
            .sheet(isPresented: $showingSystemGuide) {
                SystemWideGuideView()
            }
        }
    }

    private var heroPowerCard: some View {
        Button {
            withAnimation(.snappy) {
                store.isEnabled.toggle()
            }
        } label: {
            HStack(spacing: 16) {
                ZStack {
                    Circle()
                        .fill(store.isEnabled ? amber.opacity(0.22) : Color.white.opacity(0.08))
                        .frame(width: 48, height: 48)
                    Image(systemName: "moon.stars.fill")
                        .font(.title3)
                        .foregroundStyle(store.isEnabled ? amber : .secondary)
                }

                VStack(alignment: .leading, spacing: 3) {
                    Text(store.isEnabled ? "Sub-Zero Active" : "Dimmer Off")
                        .font(.headline)
                        .foregroundStyle(.primary)
                    Text(
                        store.isEnabled
                        ? "\(Int((store.dimLevel * 100).rounded()))% dim · \(store.kelvin)K warmth"
                        : "Tap to enable night comfort"
                    )
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                }

                Spacer()

                Toggle("", isOn: $store.isEnabled)
                    .labelsHidden()
                    .tint(amber)
            }
            .padding(20)
            .background(
                RoundedRectangle(cornerRadius: 26, style: .continuous)
                    .fill(store.isEnabled ? amber.opacity(0.16) : cardBg)
            )
        }
        .buttonStyle(.plain)
    }

    private var controlsCard: some View {
        VStack(spacing: 18) {
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Label("Sub-Zero Dimming", systemImage: "sun.min.fill")
                        .font(.subheadline.weight(.medium))
                        .foregroundStyle(.primary)
                    Spacer()
                    Text("\(Int((store.dimLevel * 100).rounded()))%")
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(amber)
                        .monospacedDigit()
                }
                Slider(
                    value: Binding(
                        get: { store.dimLevel },
                        set: {
                            store.dimLevel = $0
                            store.activePresetId = nil
                        }
                    ),
                    in: 0...1
                )
                .tint(amber)
            }

            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Label("Eye Comfort Warmth", systemImage: "sunset.fill")
                        .font(.subheadline.weight(.medium))
                        .foregroundStyle(.primary)
                    Spacer()
                    Text("\(store.kelvin)K")
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(warmOrange)
                        .monospacedDigit()
                }
                Slider(
                    value: Binding(
                        get: { store.warmthLevel },
                        set: {
                            store.warmthLevel = $0
                            store.activePresetId = nil
                        }
                    ),
                    in: 0...1
                )
                .tint(warmOrange)
            }
        }
        .padding(20)
        .background(RoundedRectangle(cornerRadius: 24, style: .continuous).fill(cardBg))
    }

    private var presetsSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Presets")
                .font(.footnote.weight(.semibold))
                .foregroundStyle(.secondary)
                .padding(.horizontal, 4)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(DimmerMath.presets) { preset in
                        let selected = store.activePresetId == preset.id
                        Button {
                            withAnimation(.snappy) {
                                store.applyPreset(preset)
                            }
                        } label: {
                            Text(preset.label)
                                .font(.subheadline.weight(.medium))
                                .padding(.horizontal, 16)
                                .padding(.vertical, 10)
                                .background(
                                    Capsule()
                                        .fill(selected ? amber.opacity(0.24) : cardBg)
                                )
                                .overlay(
                                    Capsule()
                                        .stroke(selected ? amber : Color.white.opacity(0.08), lineWidth: 1)
                                )
                                .foregroundStyle(selected ? amber : .primary)
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
        }
    }

    private var toolsSection: some View {
        VStack(spacing: 12) {
            Button {
                showingReader = true
            } label: {
                HStack(spacing: 14) {
                    Image(systemName: "book.pages.fill")
                        .font(.title3)
                        .foregroundStyle(amber)
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Night Web Reader")
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(.primary)
                        Text("Read articles in bed with sub-zero dimming")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    Spacer()
                    Image(systemName: "chevron.right")
                        .font(.footnote.weight(.semibold))
                        .foregroundStyle(.secondary)
                }
                .padding(18)
                .background(RoundedRectangle(cornerRadius: 22, style: .continuous).fill(cardBg))
            }
            .buttonStyle(.plain)

            Button {
                showingSystemGuide = true
            } label: {
                HStack(spacing: 14) {
                    Image(systemName: "switch.2")
                        .font(.title3)
                        .foregroundStyle(warmOrange)
                    VStack(alignment: .leading, spacing: 2) {
                        Text("System-Wide iOS Setup")
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(.primary)
                        Text("Enable Reduce White Point across all iOS apps")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    Spacer()
                    Image(systemName: "chevron.right")
                        .font(.footnote.weight(.semibold))
                        .foregroundStyle(.secondary)
                }
                .padding(18)
                .background(RoundedRectangle(cornerRadius: 22, style: .continuous).fill(cardBg))
            }
            .buttonStyle(.plain)
        }
    }

    private var safetyCard: some View {
        VStack(spacing: 14) {
            Toggle(isOn: $store.lowerSystemBrightness) {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Auto-Floor Display Brightness")
                        .font(.subheadline.weight(.medium))
                    Text("Drops iOS brightness to 0% while active")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            .tint(amber)

            Divider().overlay(Color.white.opacity(0.08))

            Toggle(isOn: $store.shakeToRescue) {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Shake to Rescue")
                        .font(.subheadline.weight(.medium))
                    Text("Shake iPhone to immediately turn off dimming")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            .tint(amber)
        }
        .padding(20)
        .background(RoundedRectangle(cornerRadius: 24, style: .continuous).fill(cardBg))
    }
}
