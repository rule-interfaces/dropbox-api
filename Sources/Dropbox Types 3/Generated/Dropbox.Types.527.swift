import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePaperContentAddMember: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePaperContentAddMember.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .paperContentAddMember
        }

        private init(tag: Dropbox.TeamLogEventTypePaperContentAddMember.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePaperContentAddMember.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePaperContentAddMember {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperContentAddMember = "paper_content_add_member"
    }
}
