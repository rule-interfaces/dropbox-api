public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogSessionLogInfo: Hashable, Sendable, JSON.Coded {
        indirect case desktop(Dropbox.TeamLogSessionLogInfoDesktop)
        indirect case mobile(Dropbox.TeamLogSessionLogInfoMobile)
        indirect case web(Dropbox.TeamLogSessionLogInfoWeb)
        indirect case otherValue(Dropbox.TeamLogSessionLogInfoOther)
        case other(JSON)
    }
}

extension Dropbox.TeamLogSessionLogInfo {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("desktop") { return .desktop(try Dropbox.TeamLogSessionLogInfoDesktop.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("mobile") { return .mobile(try Dropbox.TeamLogSessionLogInfoMobile.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("web") { return .web(try Dropbox.TeamLogSessionLogInfoWeb.coder.parse(json: json)) }
                if json.isObject && Dropbox.has(json, [".tag"]) { return .otherValue(try Dropbox.TeamLogSessionLogInfoOther.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .desktop(let value): try Dropbox.TeamLogSessionLogInfoDesktop.coder.json(value)
                case .mobile(let value): try Dropbox.TeamLogSessionLogInfoMobile.coder.json(value)
                case .web(let value): try Dropbox.TeamLogSessionLogInfoWeb.coder.json(value)
                case .otherValue(let value): try Dropbox.TeamLogSessionLogInfoOther.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
