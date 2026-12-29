public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogTrustedTeamsRequestAction: Hashable, Sendable, JSON.Coded {
        indirect case accepted(Dropbox.TeamLogTrustedTeamsRequestActionAccepted)
        indirect case declined(Dropbox.TeamLogTrustedTeamsRequestActionDeclined)
        indirect case expired(Dropbox.TeamLogTrustedTeamsRequestActionExpired)
        indirect case invited(Dropbox.TeamLogTrustedTeamsRequestActionInvited)
        indirect case revoked(Dropbox.TeamLogTrustedTeamsRequestActionRevoked)
        case other(JSON)
    }
}

extension Dropbox.TeamLogTrustedTeamsRequestAction {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("accepted") { return .accepted(try Dropbox.TeamLogTrustedTeamsRequestActionAccepted.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("declined") { return .declined(try Dropbox.TeamLogTrustedTeamsRequestActionDeclined.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("expired") { return .expired(try Dropbox.TeamLogTrustedTeamsRequestActionExpired.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("invited") { return .invited(try Dropbox.TeamLogTrustedTeamsRequestActionInvited.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("revoked") { return .revoked(try Dropbox.TeamLogTrustedTeamsRequestActionRevoked.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accepted(let value): try Dropbox.TeamLogTrustedTeamsRequestActionAccepted.coder.json(value)
                case .declined(let value): try Dropbox.TeamLogTrustedTeamsRequestActionDeclined.coder.json(value)
                case .expired(let value): try Dropbox.TeamLogTrustedTeamsRequestActionExpired.coder.json(value)
                case .invited(let value): try Dropbox.TeamLogTrustedTeamsRequestActionInvited.coder.json(value)
                case .revoked(let value): try Dropbox.TeamLogTrustedTeamsRequestActionRevoked.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
