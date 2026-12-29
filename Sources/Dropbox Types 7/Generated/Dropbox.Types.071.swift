public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamTeamMemberStatus: Hashable, Sendable, JSON.Coded {
        indirect case active(Dropbox.TeamTeamMemberStatusActive)
        indirect case invited(Dropbox.TeamTeamMemberStatusInvited)
        indirect case suspended(Dropbox.TeamTeamMemberStatusSuspended)
        indirect case removed(Dropbox.TeamTeamMemberStatusRemoved)
        case other(JSON)
    }
}

extension Dropbox.TeamTeamMemberStatus {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("removed") { return .removed(try Dropbox.TeamTeamMemberStatusRemoved.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("active") { return .active(try Dropbox.TeamTeamMemberStatusActive.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("invited") { return .invited(try Dropbox.TeamTeamMemberStatusInvited.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("suspended") { return .suspended(try Dropbox.TeamTeamMemberStatusSuspended.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .active(let value): try Dropbox.TeamTeamMemberStatusActive.coder.json(value)
                case .invited(let value): try Dropbox.TeamTeamMemberStatusInvited.coder.json(value)
                case .suspended(let value): try Dropbox.TeamTeamMemberStatusSuspended.coder.json(value)
                case .removed(let value): try Dropbox.TeamTeamMemberStatusRemoved.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
