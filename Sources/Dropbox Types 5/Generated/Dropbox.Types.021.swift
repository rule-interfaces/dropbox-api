public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum SharingMemberPolicyRequest: Hashable, Sendable, JSON.Coded {
        indirect case team(Dropbox.SharingMemberPolicyTeam)
        indirect case anyone(Dropbox.SharingMemberPolicyAnyone)
        indirect case teamAndApproved(Dropbox.SharingMemberPolicyTeamAndApproved)
        case other(JSON)
    }
}

extension Dropbox.SharingMemberPolicyRequest {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("team") { return .team(try Dropbox.SharingMemberPolicyTeam.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("anyone") { return .anyone(try Dropbox.SharingMemberPolicyAnyone.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_and_approved") { return .teamAndApproved(try Dropbox.SharingMemberPolicyTeamAndApproved.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .team(let value): try Dropbox.SharingMemberPolicyTeam.coder.json(value)
                case .anyone(let value): try Dropbox.SharingMemberPolicyAnyone.coder.json(value)
                case .teamAndApproved(let value): try Dropbox.SharingMemberPolicyTeamAndApproved.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
