import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgPaperDocDeleteComment: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgPaperDocDeleteComment.Tag

        public init() {
            self.tag = .paperDocDeleteComment
        }

        private init(tag: Dropbox.TeamLogEventTypeArgPaperDocDeleteComment.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgPaperDocDeleteComment.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgPaperDocDeleteComment {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperDocDeleteComment = "paper_doc_delete_comment"
    }
}
