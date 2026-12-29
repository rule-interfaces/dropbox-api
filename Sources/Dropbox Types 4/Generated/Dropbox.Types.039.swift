import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePaperDocAddComment: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePaperDocAddComment.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .paperDocAddComment
        }

        private init(tag: Dropbox.TeamLogEventTypePaperDocAddComment.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePaperDocAddComment.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePaperDocAddComment {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperDocAddComment = "paper_doc_add_comment"
    }
}
