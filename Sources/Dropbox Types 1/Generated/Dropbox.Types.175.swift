import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperSharingTeamPolicyTypePeopleWithLinkCanViewAndComment: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.PaperSharingTeamPolicyTypePeopleWithLinkCanViewAndComment.Tag

        public init() {
            self.tag = .peopleWithLinkCanViewAndComment
        }

        private init(tag: Dropbox.PaperSharingTeamPolicyTypePeopleWithLinkCanViewAndComment.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.PaperSharingTeamPolicyTypePeopleWithLinkCanViewAndComment.Tag {
    public var description: String { rawValue }
}

extension Dropbox.PaperSharingTeamPolicyTypePeopleWithLinkCanViewAndComment {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case peopleWithLinkCanViewAndComment = "people_with_link_can_view_and_comment"
    }
}
