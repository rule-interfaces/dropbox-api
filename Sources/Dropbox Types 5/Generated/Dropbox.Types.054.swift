public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum PaperSharingPublicPolicyType: Hashable, Sendable, JSON.Coded {
        indirect case peopleWithLinkCanEdit(Dropbox.PaperSharingPublicPolicyTypePeopleWithLinkCanEdit)
        indirect case peopleWithLinkCanViewAndComment(Dropbox.PaperSharingPublicPolicyTypePeopleWithLinkCanViewAndComment)
        indirect case inviteOnly(Dropbox.PaperSharingPublicPolicyTypeInviteOnly)
        indirect case disabled(Dropbox.PaperSharingPublicPolicyTypeDisabled)
        case other(JSON)
    }
}

extension Dropbox.PaperSharingPublicPolicyType {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("people_with_link_can_edit") {
                    return .peopleWithLinkCanEdit(try Dropbox.PaperSharingPublicPolicyTypePeopleWithLinkCanEdit.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("people_with_link_can_view_and_comment") {
                    return .peopleWithLinkCanViewAndComment(try Dropbox.PaperSharingPublicPolicyTypePeopleWithLinkCanViewAndComment.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("invite_only") { return .inviteOnly(try Dropbox.PaperSharingPublicPolicyTypeInviteOnly.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("disabled") { return .disabled(try Dropbox.PaperSharingPublicPolicyTypeDisabled.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .peopleWithLinkCanEdit(let value): try Dropbox.PaperSharingPublicPolicyTypePeopleWithLinkCanEdit.coder.json(value)
                case .peopleWithLinkCanViewAndComment(let value): try Dropbox.PaperSharingPublicPolicyTypePeopleWithLinkCanViewAndComment.coder.json(value)
                case .inviteOnly(let value): try Dropbox.PaperSharingPublicPolicyTypeInviteOnly.coder.json(value)
                case .disabled(let value): try Dropbox.PaperSharingPublicPolicyTypeDisabled.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
