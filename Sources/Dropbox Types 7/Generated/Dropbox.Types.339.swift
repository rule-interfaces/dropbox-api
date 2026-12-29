public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogMemberStatus: Hashable, Sendable, JSON.Coded {
        indirect case active(Dropbox.TeamLogMemberStatusActive)
        indirect case invited(Dropbox.TeamLogMemberStatusInvited)
        indirect case movedToAnotherTeam(Dropbox.TeamLogMemberStatusMovedToAnotherTeam)
        indirect case notJoined(Dropbox.TeamLogMemberStatusNotJoined)
        indirect case removed(Dropbox.TeamLogMemberStatusRemoved)
        indirect case suspended(Dropbox.TeamLogMemberStatusSuspended)
        case other(JSON)
    }
}

extension Dropbox.TeamLogMemberStatus {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("active") { return .active(try Dropbox.TeamLogMemberStatusActive.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("invited") { return .invited(try Dropbox.TeamLogMemberStatusInvited.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("moved_to_another_team") { return .movedToAnotherTeam(try Dropbox.TeamLogMemberStatusMovedToAnotherTeam.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("not_joined") { return .notJoined(try Dropbox.TeamLogMemberStatusNotJoined.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("removed") { return .removed(try Dropbox.TeamLogMemberStatusRemoved.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("suspended") { return .suspended(try Dropbox.TeamLogMemberStatusSuspended.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .active(let value): try Dropbox.TeamLogMemberStatusActive.coder.json(value)
                case .invited(let value): try Dropbox.TeamLogMemberStatusInvited.coder.json(value)
                case .movedToAnotherTeam(let value): try Dropbox.TeamLogMemberStatusMovedToAnotherTeam.coder.json(value)
                case .notJoined(let value): try Dropbox.TeamLogMemberStatusNotJoined.coder.json(value)
                case .removed(let value): try Dropbox.TeamLogMemberStatusRemoved.coder.json(value)
                case .suspended(let value): try Dropbox.TeamLogMemberStatusSuspended.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
