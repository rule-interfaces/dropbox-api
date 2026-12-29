public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamLogDashStackSharingScope: Hashable, Sendable, JSON.Coded {
        indirect case invited(Dropbox.TeamLogDashStackSharingScopeInvited)
        indirect case `public`(Dropbox.TeamLogDashStackSharingScopePublic)
        indirect case team(Dropbox.TeamLogDashStackSharingScopeTeam)
        indirect case unknown(Dropbox.TeamLogDashStackSharingScopeUnknown)
        case other(JSON)
    }
}

extension Dropbox.TeamLogDashStackSharingScope {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("invited") { return .invited(try Dropbox.TeamLogDashStackSharingScopeInvited.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("public") { return .`public`(try Dropbox.TeamLogDashStackSharingScopePublic.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team") { return .team(try Dropbox.TeamLogDashStackSharingScopeTeam.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("unknown") { return .unknown(try Dropbox.TeamLogDashStackSharingScopeUnknown.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .invited(let value): try Dropbox.TeamLogDashStackSharingScopeInvited.coder.json(value)
                case .`public`(let value): try Dropbox.TeamLogDashStackSharingScopePublic.coder.json(value)
                case .team(let value): try Dropbox.TeamLogDashStackSharingScopeTeam.coder.json(value)
                case .unknown(let value): try Dropbox.TeamLogDashStackSharingScopeUnknown.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
