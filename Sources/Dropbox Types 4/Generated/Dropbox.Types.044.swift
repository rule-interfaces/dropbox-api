import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePaperDocDeleteComment: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePaperDocDeleteComment.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .paperDocDeleteComment
        }

        private init(tag: Dropbox.TeamLogEventTypePaperDocDeleteComment.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePaperDocDeleteComment.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePaperDocDeleteComment {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperDocDeleteComment = "paper_doc_delete_comment"
    }
}
