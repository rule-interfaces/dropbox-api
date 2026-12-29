public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamLogAppLogInfo: Hashable, Sendable, JSON.Coded {
        indirect case teamLinkedApp(Dropbox.TeamLogAppLogInfoTeamLinkedApp)
        indirect case userLinkedApp(Dropbox.TeamLogAppLogInfoUserLinkedApp)
        indirect case userOrTeamLinkedApp(Dropbox.TeamLogAppLogInfoUserOrTeamLinkedApp)
        indirect case otherValue(Dropbox.TeamLogAppLogInfoOther)
        case other(JSON)
    }
}

extension Dropbox.TeamLogAppLogInfo {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("team_linked_app") { return .teamLinkedApp(try Dropbox.TeamLogAppLogInfoTeamLinkedApp.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("user_linked_app") { return .userLinkedApp(try Dropbox.TeamLogAppLogInfoUserLinkedApp.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("user_or_team_linked_app") { return .userOrTeamLinkedApp(try Dropbox.TeamLogAppLogInfoUserOrTeamLinkedApp.coder.parse(json: json)) }
                if json.isObject && Dropbox.has(json, [".tag"]) { return .otherValue(try Dropbox.TeamLogAppLogInfoOther.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .teamLinkedApp(let value): try Dropbox.TeamLogAppLogInfoTeamLinkedApp.coder.json(value)
                case .userLinkedApp(let value): try Dropbox.TeamLogAppLogInfoUserLinkedApp.coder.json(value)
                case .userOrTeamLinkedApp(let value): try Dropbox.TeamLogAppLogInfoUserOrTeamLinkedApp.coder.json(value)
                case .otherValue(let value): try Dropbox.TeamLogAppLogInfoOther.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
