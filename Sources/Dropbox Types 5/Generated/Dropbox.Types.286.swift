public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamLogAccountCaptureNotificationType: Hashable, Sendable, JSON.Coded {
        indirect case actionableNotification(Dropbox.TeamLogAccountCaptureNotificationTypeActionableNotification)
        indirect case proactiveWarningNotification(Dropbox.TeamLogAccountCaptureNotificationTypeProactiveWarningNotification)
        case other(JSON)
    }
}

extension Dropbox.TeamLogAccountCaptureNotificationType {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("actionable_notification") {
                    return .actionableNotification(try Dropbox.TeamLogAccountCaptureNotificationTypeActionableNotification.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("proactive_warning_notification") {
                    return .proactiveWarningNotification(try Dropbox.TeamLogAccountCaptureNotificationTypeProactiveWarningNotification.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .actionableNotification(let value): try Dropbox.TeamLogAccountCaptureNotificationTypeActionableNotification.coder.json(value)
                case .proactiveWarningNotification(let value): try Dropbox.TeamLogAccountCaptureNotificationTypeProactiveWarningNotification.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
