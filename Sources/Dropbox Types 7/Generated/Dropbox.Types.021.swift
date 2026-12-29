public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamRevokeDeviceSessionArg: Hashable, Sendable, JSON.Coded {
        indirect case webSession(Dropbox.TeamRevokeDeviceSessionArgWebSession)
        indirect case desktopClient(Dropbox.TeamRevokeDeviceSessionArgDesktopClient)
        indirect case mobileClient(Dropbox.TeamRevokeDeviceSessionArgMobileClient)
        case other(JSON)
    }
}

extension Dropbox.TeamRevokeDeviceSessionArg {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("web_session") { return .webSession(try Dropbox.TeamRevokeDeviceSessionArgWebSession.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("desktop_client") { return .desktopClient(try Dropbox.TeamRevokeDeviceSessionArgDesktopClient.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("mobile_client") { return .mobileClient(try Dropbox.TeamRevokeDeviceSessionArgMobileClient.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .webSession(let value): try Dropbox.TeamRevokeDeviceSessionArgWebSession.coder.json(value)
                case .desktopClient(let value): try Dropbox.TeamRevokeDeviceSessionArgDesktopClient.coder.json(value)
                case .mobileClient(let value): try Dropbox.TeamRevokeDeviceSessionArgMobileClient.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
