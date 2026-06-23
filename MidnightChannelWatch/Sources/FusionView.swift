import SwiftUI

struct FusionView: View {
    @Binding var isPresented: Bool

    @State private var selectedArcana: String? = nil
    @State private var leftIndex: Int = 0
    @State private var rightIndex: Int = 1
    @State private var phase: Phase = .picking
    @State private var result: PersonaEntry? = nil
    @State private var cardFlipped = false
    @State private var resultVisible = false

    enum Phase { case picking, fusing, result }

    private var filteredPersonas: [PersonaEntry] {
        if let arc = selectedArcana {
            return p4gPersonas.filter { $0.arcana == arc }
        }
        return p4gPersonas
    }

    private var arcanas: [String] {
        ["ALL"] + P4GArcana.allCases.map(\.rawValue)
    }

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            switch phase {
            case .picking:
                pickingView
            case .fusing:
                fusingView
            case .result:
                resultView
            }
        }
        .ignoresSafeArea()
        .onAppear { leftIndex = 0; rightIndex = min(1, filteredPersonas.count - 1) }
    }

    // MARK: - Picking

    private var pickingView: some View {
        VStack(spacing: 0) {
            // Arcana filter — solid background + high zIndex so cards never bleed through
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 4) {
                    ForEach(arcanas, id: \.self) { arc in
                        arcanaChip(arc)
                    }
                }
                .padding(.horizontal, 6)
            }
            .frame(height: 22)
            .padding(.top, 2)
            .background(Color.black)
            .zIndex(1)

            // Two persona columns
            HStack(spacing: 2) {
                personaColumn(selectedIndex: $leftIndex, otherIndex: rightIndex)
                Rectangle().fill(P4Color.yellow).frame(width: 1)
                personaColumn(selectedIndex: $rightIndex, otherIndex: leftIndex)
            }
            .frame(maxHeight: .infinity)
            .zIndex(0)

            // Compact FUSE button at bottom
            Button {
                attemptFusion()
            } label: {
                Text("FUSE")
                    .font(P4Font.label(11))
                    .foregroundColor(.black)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 4)
                    .background(P4Color.yellow)
            }
            .buttonStyle(.plain)
            .disabled(canFuse == false)
            .opacity(canFuse ? 1 : 0.4)
            .padding(.bottom, 4)
            .padding(.top, 3)
            .zIndex(1)
        }
    }

    private var canFuse: Bool {
        guard filteredPersonas.count > 1 else { return false }
        let a = filteredPersonas[safe: leftIndex]
        let b = filteredPersonas[safe: rightIndex]
        guard let a, let b else { return false }
        return a.name != b.name
    }

    private func arcanaChip(_ arc: String) -> some View {
        let isSelected = arc == "ALL" ? selectedArcana == nil : selectedArcana == arc
        return Button {
            withAnimation(.easeInOut(duration: 0.15)) {
                selectedArcana = arc == "ALL" ? nil : arc
                leftIndex = 0
                rightIndex = min(1, filteredPersonas.count - 1)
            }
        } label: {
            Text(arc == "ALL" ? "ALL" : String(arc.prefix(3)).uppercased())
                .font(P4Font.label(7))
                .foregroundColor(isSelected ? .black : P4Color.cream)
                .padding(.horizontal, 4)
                .padding(.vertical, 2)
                .background(isSelected ? P4Color.yellow : Color.white.opacity(0.1))
        }
        .buttonStyle(.plain)
    }

    private func personaColumn(selectedIndex: Binding<Int>, otherIndex: Int) -> some View {
        let personas = filteredPersonas
        return ScrollViewReader { proxy in
            ScrollView(.vertical, showsIndicators: false) {
                LazyVStack(spacing: 3) {
                    ForEach(Array(personas.enumerated()), id: \.element.name) { i, p in
                        let isSelected = selectedIndex.wrappedValue == i
                        let isOther = otherIndex < personas.count && personas[otherIndex].name == p.name
                        Button {
                            withAnimation(.easeInOut(duration: 0.1)) {
                                selectedIndex.wrappedValue = i
                            }
                        } label: {
                            personaCardSmall(p, selected: isSelected, dimmed: isOther)
                        }
                        .buttonStyle(.plain)
                        .id(i)
                    }
                }
                .padding(.vertical, 4)
                .padding(.horizontal, 3)
            }
            .onChange(of: selectedIndex.wrappedValue) { _, idx in
                withAnimation { proxy.scrollTo(idx, anchor: .center) }
            }
        }
    }

    private func personaCardSmall(_ p: PersonaEntry, selected: Bool, dimmed: Bool) -> some View {
        VStack(spacing: 1) {
            Image("i_prc\(String(format: "%03x", p.imageIndex))")
                .resizable()
                .scaledToFit()
                .frame(width: 60, height: 60)
                .opacity(dimmed ? 0.3 : 1.0)
            Text(p.name)
                .font(P4Font.label(7))
                .foregroundColor(selected ? P4Color.yellow : P4Color.cream.opacity(dimmed ? 0.3 : 0.8))
                .lineLimit(1)
                .minimumScaleFactor(0.5)
                .frame(maxWidth: .infinity)
        }
        .padding(3)
        .background(
            RoundedRectangle(cornerRadius: 3)
                .fill(selected ? Color.white.opacity(0.12) : Color.clear)
                .overlay(
                    RoundedRectangle(cornerRadius: 3)
                        .stroke(selected ? P4Color.yellow : Color.clear, lineWidth: 1)
                )
        )
    }

    // MARK: - Fusion animation

    private func attemptFusion() {
        let personas = filteredPersonas
        guard let a = personas[safe: leftIndex],
              let b = personas[safe: rightIndex] else { return }
        let fused = fusePersonas(a, b)
        result = fused
        phase = .fusing
        cardFlipped = false
        resultVisible = false

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
            withAnimation(.easeInOut(duration: 0.5)) { cardFlipped = true }
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.4) {
            withAnimation(.easeIn(duration: 0.3)) { resultVisible = true }
            phase = .result
        }
    }

    private var fusingView: some View {
        VStack {
            Spacer()
            Text("FUSION")
                .font(P4Font.label(14))
                .foregroundColor(P4Color.yellow)
                .tracking(4)
            Spacer()
            ZStack {
                RoundedRectangle(cornerRadius: 8)
                    .fill(P4Color.cream.opacity(0.15))
                    .frame(width: 80, height: 80)
                ProgressView()
                    .tint(P4Color.yellow)
            }
            Spacer()
        }
    }

    // MARK: - Result

    private var resultView: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            if let r = result {
                // ScrollView so nothing clips on any watch size
                ScrollView(.vertical, showsIndicators: false) {
                    VStack(spacing: 4) {
                        Text("RESULT")
                            .font(P4Font.label(9))
                            .foregroundColor(P4Color.yellow)
                            .tracking(3)
                            .padding(.top, 6)

                        Image("i_prc\(String(format: "%03x", r.imageIndex))")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 100, height: 100)
                            .opacity(resultVisible ? 1 : 0)
                            .scaleEffect(resultVisible ? 1 : 0.5)
                            .animation(.spring(duration: 0.5), value: resultVisible)

                        Text(r.name)
                            .font(P4Font.label(13))
                            .foregroundColor(P4Color.cream)
                        Text(r.arcana.uppercased())
                            .font(P4Font.label(8))
                            .foregroundColor(P4Color.yellow)
                            .tracking(2)
                        Text("LV \(r.level)")
                            .font(P4Font.label(8))
                            .foregroundColor(P4Color.cream.opacity(0.7))

                        if !r.skills.isEmpty {
                            VStack(spacing: 1) {
                                ForEach(r.skills.prefix(3), id: \.self) { skill in
                                    Text(skill)
                                        .font(P4Font.label(7))
                                        .foregroundColor(P4Color.cream.opacity(0.6))
                                }
                            }
                            .padding(.top, 2)
                        }

                        Button {
                            phase = .picking
                            isPresented = false
                        } label: {
                            Text("RETURN")
                                .font(P4Font.label(10))
                                .foregroundColor(.black)
                                .padding(.horizontal, 24)
                                .padding(.vertical, 4)
                                .background(P4Color.yellow)
                        }
                        .buttonStyle(.plain)
                        .padding(.top, 6)
                        .padding(.bottom, 6)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.horizontal, 8)
                }
                .opacity(resultVisible ? 1 : 0)
            } else {
                // No valid fusion
                VStack(spacing: 8) {
                    Spacer()
                    Text("NO FUSION")
                        .font(P4Font.label(13))
                        .foregroundColor(P4Color.yellow)
                    Text("These personas\ncannot be fused.")
                        .font(P4Font.label(9))
                        .foregroundColor(P4Color.cream.opacity(0.7))
                        .multilineTextAlignment(.center)
                    Spacer()
                    Button {
                        phase = .picking
                    } label: {
                        Text("BACK")
                            .font(P4Font.label(10))
                            .foregroundColor(.black)
                            .padding(.horizontal, 24)
                            .padding(.vertical, 4)
                            .background(P4Color.yellow)
                    }
                    .buttonStyle(.plain)
                    .padding(.bottom, 4)
                }
                .padding(.horizontal, 8)
                .onAppear { resultVisible = true }
                .opacity(resultVisible ? 1 : 0)
            }
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                withAnimation { resultVisible = true }
            }
        }
    }
}

// MARK: - Safe subscript
private extension Array {
    subscript(safe index: Int) -> Element? {
        indices.contains(index) ? self[index] : nil
    }
}

