import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePaperDocChangeMemberRole: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePaperDocChangeMemberRole.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .paperDocChangeMemberRole
        }

        private init(tag: Dropbox.TeamLogEventTypePaperDocChangeMemberRole.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePaperDocChangeMemberRole.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePaperDocChangeMemberRole {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperDocChangeMemberRole = "paper_doc_change_member_role"
    }
}
