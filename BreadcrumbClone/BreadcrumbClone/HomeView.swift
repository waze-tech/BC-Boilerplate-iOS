import CoreImage.CIFilterBuiltins
import SwiftUI

struct HomeView: View {
    @State private var path: [PrototypeDestination] = []
    @State private var isCheckedIn: Bool

    private let context = CIContext()
    private let qrFilter = CIFilter.qrCodeGenerator()

    init(initialCheckedIn: Bool = true) {
        _isCheckedIn = State(initialValue: initialCheckedIn)
    }

    var body: some View {
        NavigationStack(path: $path) {
            ZStack {
                Color.screenBackground
                    .ignoresSafeArea()

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 22) {
                        header
                        profileCard

                        if isCheckedIn {
                            checkedInCard
                            checkedInGrid
                            checkedInFooter
                        } else {
                            notCheckedInCard
                            notCheckedInGrid
                        }
                    }
                    .padding(.horizontal, 14)
                    .padding(.top, 18)
                    .padding(.bottom, 28)
                }
            }
            .navigationBarHidden(true)
            .navigationDestination(for: PrototypeDestination.self) { destination in
                PrototypeDestinationView(destination: destination, isCheckedIn: $isCheckedIn)
            }
        }
    }

    private var header: some View {
        HStack(alignment: .center) {
            Button(action: {}) {
                Image(systemName: "line.3.horizontal")
                    .font(.system(size: 28, weight: .semibold))
                    .foregroundStyle(Color.ink)
                    .frame(width: 42, height: 42)
            }
            .buttonStyle(.plain)

            Spacer()

            HStack(spacing: 14) {
                ZStack(alignment: .topTrailing) {
                    Image(systemName: "bell.badge")
                        .font(.system(size: 26, weight: .medium))
                        .foregroundStyle(Color.ink)
                        .frame(width: 38, height: 38)

                    Text("9+")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundStyle(.black)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 6)
                        .background(Color.badge)
                        .clipShape(RoundedRectangle(cornerRadius: 6))
                        .offset(x: 10, y: -8)
                }

                Circle()
                    .fill(
                        LinearGradient(
                            colors: [
                                Color(red: 0.86, green: 0.84, blue: 0.8),
                                Color(red: 0.66, green: 0.64, blue: 0.62),
                                Color(red: 0.44, green: 0.47, blue: 0.57)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .overlay {
                        Circle()
                            .stroke(Color.ink.opacity(0.75), lineWidth: 4)
                    }
                    .frame(width: 60, height: 60)
            }
        }
        .padding(.top, 4)
    }

    private var profileCard: some View {
        PrototypeCard {
            HStack(spacing: 18) {
                qrCodeImage
                    .interpolation(.none)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 122, height: 122)

                VStack(alignment: .leading, spacing: 20) {
                    Text("Tom Noctor")
                        .font(.system(size: 29, weight: .semibold))
                        .foregroundStyle(.black)

                    Text("+353 87 622 2280")
                        .font(.system(size: 27, weight: .regular))
                        .foregroundStyle(.black)
                }

                Spacer(minLength: 0)
            }
            .padding(.horizontal, 24)
            .padding(.vertical, 22)
        }
    }

    private var checkedInCard: some View {
        PrototypeCard {
            VStack(alignment: .leading, spacing: 20) {
                HStack(alignment: .top, spacing: 16) {
                    logoMark
                        .frame(width: 74, height: 74)

                    VStack(alignment: .leading, spacing: 2) {
                        Text("New Office Fitout (RM)")
                            .font(.system(size: 24, weight: .regular))
                            .foregroundStyle(Color.secondaryText)

                        Text("1 Moorgate We Work, Fore Street Avenue,...")
                            .font(.system(size: 28, weight: .semibold))
                            .foregroundStyle(Color.ink)
                            .lineLimit(1)
                    }
                }

                Button(action: {
                    isCheckedIn = false
                }) {
                    Text("Check Out")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 92)
                        .background(Color.checkout)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                        .shadow(color: .black.opacity(0.12), radius: 10, y: 6)
                }
                .buttonStyle(.plain)
                .padding(.horizontal, 34)

                Rectangle()
                    .fill(Color.separator)
                    .frame(height: 4)
                    .padding(.horizontal, 34)

                VStack(alignment: .leading, spacing: 4) {
                    Text("Check in time")
                        .font(.system(size: 26, weight: .regular))
                        .foregroundStyle(Color.ink)

                    Text("Fri, 20 Feb   8:26 PM")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundStyle(Color.ink)
                }
            }
            .padding(.horizontal, 18)
            .padding(.vertical, 18)
        }
    }

    private var notCheckedInCard: some View {
        PrototypeCard {
            VStack(alignment: .leading, spacing: 20) {
                VStack(alignment: .leading, spacing: 10) {
                    Text("You are currently not checked in")
                        .font(.system(size: 30, weight: .regular))
                        .foregroundStyle(Color.ink)

                    Text("Use the options below to check into site")
                        .font(.system(size: 23, weight: .regular))
                        .foregroundStyle(Color.ink)
                }

                HStack(spacing: 14) {
                    PrimaryActionButton(title: "Scan QR", systemName: PrototypeDestination.scanQR.systemImage) {
                        path.append(.scanQR)
                    }
                    PrimaryActionButton(title: "Check In", systemName: PrototypeDestination.checkIn.systemImage) {
                        path.append(.checkIn)
                    }
                }

                SecondaryActionButton(title: "Offsite", systemName: PrototypeDestination.offsite.systemImage) {
                    path.append(.offsite)
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 18)
        }
    }

    private var checkedInGrid: some View {
        LazyVGrid(
            columns: Array(repeating: GridItem(.flexible(), spacing: 14), count: 4),
            alignment: .leading,
            spacing: 14
        ) {
            actionTile(label: "Forms", icon: PrototypeDestination.myForms.systemImage, destination: .myForms)
            actionTile(label: "Permits", icon: PrototypeDestination.permits.systemImage, destination: .permits)
            actionTile(label: "Inductions", icon: PrototypeDestination.inductions.systemImage, destination: .inductions)
            actionTile(label: "Asset\nTracker", icon: PrototypeDestination.assetTracker.systemImage, destination: .assetTracker)
            actionTile(label: "RAMS", icon: PrototypeDestination.rams.systemImage, destination: .rams)
        }
    }

    private var notCheckedInGrid: some View {
        LazyVGrid(
            columns: [
                GridItem(.fixed(132), spacing: 14),
                GridItem(.fixed(132), spacing: 14)
            ],
            alignment: .leading,
            spacing: 14
        ) {
            actionTile(label: "My Forms", icon: PrototypeDestination.myForms.systemImage, destination: .myForms)
            actionTile(label: "Asset\nTracker", icon: PrototypeDestination.assetTracker.systemImage, destination: .assetTracker)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var checkedInFooter: some View {
        VStack(spacing: 12) {
            HStack(spacing: 18) {
                PrimaryActionButton(title: "Scan QR", systemName: PrototypeDestination.scanQR.systemImage) {
                    path.append(.scanQR)
                }
                PrimaryActionButton(title: "Additional\nCheck In", systemName: PrototypeDestination.additionalCheckIn.systemImage) {
                    path.append(.additionalCheckIn)
                }
            }

            SecondaryActionButton(title: "Offsite", systemName: PrototypeDestination.offsite.systemImage) {
                path.append(.offsite)
            }
        }
    }

    private func actionTile(label: String, icon: String, destination: PrototypeDestination) -> some View {
        Button {
            path.append(destination)
        } label: {
            VStack(spacing: 14) {
                Spacer(minLength: 0)

                Image(systemName: icon)
                    .font(.system(size: 40, weight: .regular))
                    .foregroundStyle(Color.ink)
                    .frame(height: 44)

                Text(label)
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundStyle(Color.ink)
                    .multilineTextAlignment(.center)
                    .lineSpacing(-2)

                Spacer(minLength: 0)
            }
            .frame(maxWidth: .infinity)
            .frame(height: 160)
            .background(.white)
            .clipShape(RoundedRectangle(cornerRadius: 10))
            .shadow(color: .black.opacity(0.08), radius: 10, y: 4)
        }
        .buttonStyle(.plain)
    }

    private var logoMark: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 10)
                .fill(Color.gray.opacity(0.12))

            VStack(spacing: 0) {
                Text("LdCON")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundStyle(Color.secondaryText)

                Text("construction")
                    .font(.system(size: 6, weight: .regular))
                    .tracking(0.8)
                    .foregroundStyle(Color.secondaryText.opacity(0.8))
            }
        }
    }

    private var qrCodeImage: Image {
        qrFilter.message = Data("Tom Noctor +353876222280".utf8)

        if
            let outputImage = qrFilter.outputImage?.transformed(by: CGAffineTransform(scaleX: 10, y: 10)),
            let cgImage = context.createCGImage(outputImage, from: outputImage.extent)
        {
            return Image(decorative: cgImage, scale: 1, orientation: .up)
        }

        return Image(systemName: "qrcode")
    }
}

struct PrototypeDestinationView: View {
    let destination: PrototypeDestination
    @Binding var isCheckedIn: Bool

    private let forms = [
        MockForm(title: "Daily Safety Briefing", status: "Pending"),
        MockForm(title: "Visitor Induction", status: "Completed"),
        MockForm(title: "Toolbox Talk Record", status: "In Review")
    ]

    private let checklist = [
        MockChecklistItem(title: "PPE verified", detail: "Hard hat, vest, and boots confirmed."),
        MockChecklistItem(title: "Supervisor notified", detail: "Design flow placeholder for stakeholder alert."),
        MockChecklistItem(title: "Site zone selected", detail: "Mock zone B2 with office fitout package.")
    ]

    var body: some View {
        SectionShell(title: destination.title, subtitle: destination.subtitle) {
            PrototypeCard {
                VStack(alignment: .leading, spacing: 14) {
                    Label("Prototype Flow", systemImage: destination.systemImage)
                        .font(.system(size: 22, weight: .bold))
                        .foregroundStyle(Color.ink)

                    Text("This screen is intentionally design-led: it demonstrates hierarchy, spacing, and interaction states without backend integration yet.")
                        .font(.system(size: 18, weight: .medium))
                        .foregroundStyle(Color.secondaryText)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .padding(18)
            }

            switch destination {
            case .myForms:
                PrototypeCard {
                    VStack(spacing: 14) {
                        ForEach(forms) { form in
                            row(title: form.title, trailing: form.status)
                        }
                    }
                    .padding(18)
                }
            case .permits, .inductions, .assetTracker, .rams:
                PrototypeCard {
                    VStack(spacing: 14) {
                        ForEach(checklist) { item in
                            VStack(alignment: .leading, spacing: 6) {
                                Text(item.title)
                                    .font(.system(size: 20, weight: .semibold))
                                    .foregroundStyle(Color.ink)
                                Text(item.detail)
                                    .font(.system(size: 16, weight: .medium))
                                    .foregroundStyle(Color.secondaryText)
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                            if item.id != checklist.last?.id {
                                Divider()
                            }
                        }
                    }
                    .padding(18)
                }
            case .scanQR:
                PrototypeCard {
                    VStack(spacing: 18) {
                        RoundedRectangle(cornerRadius: 24)
                            .stroke(style: StrokeStyle(lineWidth: 3, dash: [10, 8]))
                            .foregroundStyle(Color.ink.opacity(0.6))
                            .frame(height: 280)
                            .overlay {
                                Image(systemName: "qrcode.viewfinder")
                                    .font(.system(size: 72, weight: .medium))
                                    .foregroundStyle(Color.ink.opacity(0.75))
                            }

                        Text("Camera scanning placeholder")
                            .font(.system(size: 20, weight: .semibold))
                            .foregroundStyle(Color.ink)
                    }
                    .padding(18)
                }
            case .checkIn, .additionalCheckIn:
                PrototypeCard {
                    VStack(spacing: 16) {
                        row(title: "Selected Site", trailing: "Moorgate We Work")
                        row(title: "Zone", trailing: destination == .checkIn ? "Main Entry" : "Secondary Access")
                        row(title: "Status", trailing: isCheckedIn ? "Checked In" : "Ready")

                        PrimaryActionButton(title: isCheckedIn ? "Already Checked In" : "Confirm Check In", systemName: "checkmark.circle.fill") {
                            isCheckedIn = true
                        }
                    }
                    .padding(18)
                }
            case .offsite:
                PrototypeCard {
                    VStack(alignment: .leading, spacing: 18) {
                        Text("Switching to offsite changes the home state and hides the checked-in worksite card.")
                            .font(.system(size: 18, weight: .medium))
                            .foregroundStyle(Color.secondaryText)

                        SecondaryActionButton(title: isCheckedIn ? "Mark Offsite" : "Already Offsite", systemName: "calendar.badge.clock") {
                            isCheckedIn = false
                        }
                    }
                    .padding(18)
                }
            }
        }
    }

    private func row(title: String, trailing: String) -> some View {
        HStack {
            Text(title)
                .font(.system(size: 18, weight: .medium))
                .foregroundStyle(Color.ink)
            Spacer()
            Text(trailing)
                .font(.system(size: 18, weight: .semibold))
                .foregroundStyle(Color.secondaryText)
        }
    }
}

#Preview("Checked In Flow") {
    HomeView()
}

#Preview("Offsite Flow") {
    HomeView(initialCheckedIn: false)
}
