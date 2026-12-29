import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePaperContentRemoveMember: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePaperContentRemoveMember.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .paperContentRemoveMember
        }

        private init(tag: Dropbox.TeamLogEventTypePaperContentRemoveMember.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePaperContentRemoveMember.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePaperContentRemoveMember {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperContentRemoveMember = "paper_content_remove_member"
    }
}
