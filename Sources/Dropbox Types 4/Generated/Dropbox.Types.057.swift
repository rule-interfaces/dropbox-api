import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePaperDocUnresolveComment: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePaperDocUnresolveComment.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .paperDocUnresolveComment
        }

        private init(tag: Dropbox.TeamLogEventTypePaperDocUnresolveComment.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePaperDocUnresolveComment.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePaperDocUnresolveComment {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperDocUnresolveComment = "paper_doc_unresolve_comment"
    }
}
