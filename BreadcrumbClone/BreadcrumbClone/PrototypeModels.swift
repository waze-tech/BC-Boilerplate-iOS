import Foundation

enum PrototypeDestination: String, Hashable {
    case myForms
    case permits
    case inductions
    case assetTracker
    case rams
    case scanQR
    case checkIn
    case additionalCheckIn
    case offsite

    var title: String {
        switch self {
        case .myForms: return "Forms"
        case .permits: return "Permits"
        case .inductions: return "Inductions"
        case .assetTracker: return "Asset Tracker"
        case .rams: return "RAMS"
        case .scanQR: return "Scan QR"
        case .checkIn: return "Check In"
        case .additionalCheckIn: return "Additional Check In"
        case .offsite: return "Offsite"
        }
    }

    var systemImage: String {
        switch self {
        case .myForms: return "doc.text"
        case .permits: return "lock.square"
        case .inductions: return "list.bullet.clipboard"
        case .assetTracker: return "tractor"
        case .rams: return "doc.plaintext"
        case .scanQR: return "qrcode.viewfinder"
        case .checkIn, .additionalCheckIn: return "mappin.and.ellipse"
        case .offsite: return "calendar.badge.clock"
        }
    }

    var subtitle: String {
        switch self {
        case .myForms:
            return "Mock documents and form completion flow."
        case .permits:
            return "Permit overview, approval states, and current access."
        case .inductions:
            return "Training modules and onboarding checklist."
        case .assetTracker:
            return "Assigned tools, machine status, and location details."
        case .rams:
            return "Risk assessments and method statements."
        case .scanQR:
            return "Prototype scanning handoff with camera placeholder."
        case .checkIn:
            return "Standard site check-in flow with site selection."
        case .additionalCheckIn:
            return "Secondary check-in for another worksite."
        case .offsite:
            return "Switch work status to offsite with confirmation."
        }
    }
}

struct MockForm: Identifiable {
    let id = UUID()
    let title: String
    let status: String
}

struct MockChecklistItem: Identifiable {
    let id = UUID()
    let title: String
    let detail: String
}
