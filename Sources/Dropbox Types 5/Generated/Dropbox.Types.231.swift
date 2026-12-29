public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamCommonMemberSpaceLimitType: Hashable, Sendable, JSON.Coded {
        indirect case off(Dropbox.TeamCommonMemberSpaceLimitTypeOff)
        indirect case alertOnly(Dropbox.TeamCommonMemberSpaceLimitTypeAlertOnly)
        indirect case stopSync(Dropbox.TeamCommonMemberSpaceLimitTypeStopSync)
        case other(JSON)
    }
}

extension Dropbox.TeamCommonMemberSpaceLimitType {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("off") { return .off(try Dropbox.TeamCommonMemberSpaceLimitTypeOff.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("alert_only") { return .alertOnly(try Dropbox.TeamCommonMemberSpaceLimitTypeAlertOnly.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("stop_sync") { return .stopSync(try Dropbox.TeamCommonMemberSpaceLimitTypeStopSync.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .off(let value): try Dropbox.TeamCommonMemberSpaceLimitTypeOff.coder.json(value)
                case .alertOnly(let value): try Dropbox.TeamCommonMemberSpaceLimitTypeAlertOnly.coder.json(value)
                case .stopSync(let value): try Dropbox.TeamCommonMemberSpaceLimitTypeStopSync.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
