import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperSharingPublicPolicyTypePeopleWithLinkCanViewAndComment: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.PaperSharingPublicPolicyTypePeopleWithLinkCanViewAndComment.Tag

        public init() {
            self.tag = .peopleWithLinkCanViewAndComment
        }

        private init(tag: Dropbox.PaperSharingPublicPolicyTypePeopleWithLinkCanViewAndComment.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.PaperSharingPublicPolicyTypePeopleWithLinkCanViewAndComment.Tag {
    public var description: String { rawValue }
}

extension Dropbox.PaperSharingPublicPolicyTypePeopleWithLinkCanViewAndComment {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case peopleWithLinkCanViewAndComment = "people_with_link_can_view_and_comment"
    }
}
