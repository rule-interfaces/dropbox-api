public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamLogTrustedTeamsRequestState: Hashable, Sendable, JSON.Coded {
        indirect case invited(Dropbox.TeamLogTrustedTeamsRequestStateInvited)
        indirect case linked(Dropbox.TeamLogTrustedTeamsRequestStateLinked)
        indirect case unlinked(Dropbox.TeamLogTrustedTeamsRequestStateUnlinked)
        case other(JSON)
    }
}

extension Dropbox.TeamLogTrustedTeamsRequestState {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("invited") { return .invited(try Dropbox.TeamLogTrustedTeamsRequestStateInvited.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("linked") { return .linked(try Dropbox.TeamLogTrustedTeamsRequestStateLinked.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("unlinked") { return .unlinked(try Dropbox.TeamLogTrustedTeamsRequestStateUnlinked.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .invited(let value): try Dropbox.TeamLogTrustedTeamsRequestStateInvited.coder.json(value)
                case .linked(let value): try Dropbox.TeamLogTrustedTeamsRequestStateLinked.coder.json(value)
                case .unlinked(let value): try Dropbox.TeamLogTrustedTeamsRequestStateUnlinked.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
