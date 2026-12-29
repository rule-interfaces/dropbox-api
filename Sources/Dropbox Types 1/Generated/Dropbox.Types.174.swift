import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperSharingTeamPolicyTypePeopleWithLinkCanEdit: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.PaperSharingTeamPolicyTypePeopleWithLinkCanEdit.Tag

        public init() {
            self.tag = .peopleWithLinkCanEdit
        }

        private init(tag: Dropbox.PaperSharingTeamPolicyTypePeopleWithLinkCanEdit.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.PaperSharingTeamPolicyTypePeopleWithLinkCanEdit.Tag {
    public var description: String { rawValue }
}

extension Dropbox.PaperSharingTeamPolicyTypePeopleWithLinkCanEdit {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case peopleWithLinkCanEdit = "people_with_link_can_edit"
    }
}
