import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePaperDocResolveComment: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePaperDocResolveComment.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .paperDocResolveComment
        }

        private init(tag: Dropbox.TeamLogEventTypePaperDocResolveComment.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePaperDocResolveComment.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePaperDocResolveComment {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperDocResolveComment = "paper_doc_resolve_comment"
    }
}
