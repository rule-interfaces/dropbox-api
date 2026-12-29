public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum PaperSharingTeamPolicyType: Hashable, Sendable, JSON.Coded {
        indirect case peopleWithLinkCanEdit(Dropbox.PaperSharingTeamPolicyTypePeopleWithLinkCanEdit)
        indirect case peopleWithLinkCanViewAndComment(Dropbox.PaperSharingTeamPolicyTypePeopleWithLinkCanViewAndComment)
        indirect case inviteOnly(Dropbox.PaperSharingTeamPolicyTypeInviteOnly)
        case other(JSON)
    }
}

extension Dropbox.PaperSharingTeamPolicyType {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("people_with_link_can_edit") {
                    return .peopleWithLinkCanEdit(try Dropbox.PaperSharingTeamPolicyTypePeopleWithLinkCanEdit.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("people_with_link_can_view_and_comment") {
                    return .peopleWithLinkCanViewAndComment(try Dropbox.PaperSharingTeamPolicyTypePeopleWithLinkCanViewAndComment.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("invite_only") { return .inviteOnly(try Dropbox.PaperSharingTeamPolicyTypeInviteOnly.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .peopleWithLinkCanEdit(let value): try Dropbox.PaperSharingTeamPolicyTypePeopleWithLinkCanEdit.coder.json(value)
                case .peopleWithLinkCanViewAndComment(let value): try Dropbox.PaperSharingTeamPolicyTypePeopleWithLinkCanViewAndComment.coder.json(value)
                case .inviteOnly(let value): try Dropbox.PaperSharingTeamPolicyTypeInviteOnly.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
