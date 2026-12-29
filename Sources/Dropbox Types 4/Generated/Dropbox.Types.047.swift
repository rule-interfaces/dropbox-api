import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePaperDocEditComment: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePaperDocEditComment.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .paperDocEditComment
        }

        private init(tag: Dropbox.TeamLogEventTypePaperDocEditComment.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePaperDocEditComment.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePaperDocEditComment {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperDocEditComment = "paper_doc_edit_comment"
    }
}
