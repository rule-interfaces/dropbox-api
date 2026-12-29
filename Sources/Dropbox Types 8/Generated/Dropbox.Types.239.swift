public import Dropbox_Types_1
public import Dropbox_Types_6
public import JSON

extension Dropbox {
    public enum TeamLogLinkedDeviceLogInfo: Hashable, Sendable, JSON.Coded {
        indirect case desktopDeviceSession(Dropbox.TeamLogLinkedDeviceLogInfoDesktopDeviceSession)
        indirect case legacyDeviceSession(Dropbox.TeamLogLinkedDeviceLogInfoLegacyDeviceSession)
        indirect case mobileDeviceSession(Dropbox.TeamLogLinkedDeviceLogInfoMobileDeviceSession)
        indirect case webDeviceSession(Dropbox.TeamLogLinkedDeviceLogInfoWebDeviceSession)
        case other(JSON)
    }
}

extension Dropbox.TeamLogLinkedDeviceLogInfo {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("desktop_device_session") {
                    return .desktopDeviceSession(try Dropbox.TeamLogLinkedDeviceLogInfoDesktopDeviceSession.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("web_device_session") { return .webDeviceSession(try Dropbox.TeamLogLinkedDeviceLogInfoWebDeviceSession.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("mobile_device_session") { return .mobileDeviceSession(try Dropbox.TeamLogLinkedDeviceLogInfoMobileDeviceSession.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("legacy_device_session") { return .legacyDeviceSession(try Dropbox.TeamLogLinkedDeviceLogInfoLegacyDeviceSession.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .desktopDeviceSession(let value): try Dropbox.TeamLogLinkedDeviceLogInfoDesktopDeviceSession.coder.json(value)
                case .legacyDeviceSession(let value): try Dropbox.TeamLogLinkedDeviceLogInfoLegacyDeviceSession.coder.json(value)
                case .mobileDeviceSession(let value): try Dropbox.TeamLogLinkedDeviceLogInfoMobileDeviceSession.coder.json(value)
                case .webDeviceSession(let value): try Dropbox.TeamLogLinkedDeviceLogInfoWebDeviceSession.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
