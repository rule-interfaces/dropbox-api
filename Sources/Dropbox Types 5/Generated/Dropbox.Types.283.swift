public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamLogDeviceType: Hashable, Sendable, JSON.Coded {
        indirect case desktop(Dropbox.TeamLogDeviceTypeDesktop)
        indirect case mobile(Dropbox.TeamLogDeviceTypeMobile)
        case other(JSON)
    }
}

extension Dropbox.TeamLogDeviceType {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("desktop") { return .desktop(try Dropbox.TeamLogDeviceTypeDesktop.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("mobile") { return .mobile(try Dropbox.TeamLogDeviceTypeMobile.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .desktop(let value): try Dropbox.TeamLogDeviceTypeDesktop.coder.json(value)
                case .mobile(let value): try Dropbox.TeamLogDeviceTypeMobile.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
