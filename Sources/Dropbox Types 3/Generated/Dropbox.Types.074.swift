import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgPaperDocUnresolveComment: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgPaperDocUnresolveComment.Tag

        public init() {
            self.tag = .paperDocUnresolveComment
        }

        private init(tag: Dropbox.TeamLogEventTypeArgPaperDocUnresolveComment.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgPaperDocUnresolveComment.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgPaperDocUnresolveComment {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperDocUnresolveComment = "paper_doc_unresolve_comment"
    }
}
