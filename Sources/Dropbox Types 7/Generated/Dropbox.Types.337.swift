public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogTeamMembershipType: Hashable, Sendable, JSON.Coded {
        indirect case free(Dropbox.TeamLogTeamMembershipTypeFree)
        indirect case full(Dropbox.TeamLogTeamMembershipTypeFull)
        indirect case guest(Dropbox.TeamLogTeamMembershipTypeGuest)
        case other(JSON)
    }
}

extension Dropbox.TeamLogTeamMembershipType {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("free") { return .free(try Dropbox.TeamLogTeamMembershipTypeFree.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("full") { return .full(try Dropbox.TeamLogTeamMembershipTypeFull.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("guest") { return .guest(try Dropbox.TeamLogTeamMembershipTypeGuest.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .free(let value): try Dropbox.TeamLogTeamMembershipTypeFree.coder.json(value)
                case .full(let value): try Dropbox.TeamLogTeamMembershipTypeFull.coder.json(value)
                case .guest(let value): try Dropbox.TeamLogTeamMembershipTypeGuest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
