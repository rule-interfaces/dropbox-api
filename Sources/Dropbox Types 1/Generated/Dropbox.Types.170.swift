import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperSharingPublicPolicyTypePeopleWithLinkCanEdit: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.PaperSharingPublicPolicyTypePeopleWithLinkCanEdit.Tag

        public init() {
            self.tag = .peopleWithLinkCanEdit
        }

        private init(tag: Dropbox.PaperSharingPublicPolicyTypePeopleWithLinkCanEdit.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.PaperSharingPublicPolicyTypePeopleWithLinkCanEdit.Tag {
    public var description: String { rawValue }
}

extension Dropbox.PaperSharingPublicPolicyTypePeopleWithLinkCanEdit {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case peopleWithLinkCanEdit = "people_with_link_can_edit"
    }
}
