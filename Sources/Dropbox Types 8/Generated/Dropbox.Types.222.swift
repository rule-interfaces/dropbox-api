public import Dropbox_Types_1
public import Dropbox_Types_5
public import Dropbox_Types_7
public import JSON

extension Dropbox {
    public enum TeamLogDeviceSessionLogInfo: Hashable, Sendable, JSON.Coded {
        indirect case desktopDeviceSession(Dropbox.TeamLogDeviceSessionLogInfoDesktopDeviceSession)
        indirect case legacyDeviceSession(Dropbox.TeamLogDeviceSessionLogInfoLegacyDeviceSession)
        indirect case mobileDeviceSession(Dropbox.TeamLogDeviceSessionLogInfoMobileDeviceSession)
        indirect case webDeviceSession(Dropbox.TeamLogDeviceSessionLogInfoWebDeviceSession)
        indirect case otherValue(Dropbox.TeamLogDeviceSessionLogInfoOther)
        case other(JSON)
    }
}

extension Dropbox.TeamLogDeviceSessionLogInfo {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("desktop_device_session") {
                    return .desktopDeviceSession(try Dropbox.TeamLogDeviceSessionLogInfoDesktopDeviceSession.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("web_device_session") { return .webDeviceSession(try Dropbox.TeamLogDeviceSessionLogInfoWebDeviceSession.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("mobile_device_session") {
                    return .mobileDeviceSession(try Dropbox.TeamLogDeviceSessionLogInfoMobileDeviceSession.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("legacy_device_session") {
                    return .legacyDeviceSession(try Dropbox.TeamLogDeviceSessionLogInfoLegacyDeviceSession.coder.parse(json: json))
                }
                if json.isObject && Dropbox.has(json, [".tag"]) { return .otherValue(try Dropbox.TeamLogDeviceSessionLogInfoOther.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .desktopDeviceSession(let value): try Dropbox.TeamLogDeviceSessionLogInfoDesktopDeviceSession.coder.json(value)
                case .legacyDeviceSession(let value): try Dropbox.TeamLogDeviceSessionLogInfoLegacyDeviceSession.coder.json(value)
                case .mobileDeviceSession(let value): try Dropbox.TeamLogDeviceSessionLogInfoMobileDeviceSession.coder.json(value)
                case .webDeviceSession(let value): try Dropbox.TeamLogDeviceSessionLogInfoWebDeviceSession.coder.json(value)
                case .otherValue(let value): try Dropbox.TeamLogDeviceSessionLogInfoOther.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
