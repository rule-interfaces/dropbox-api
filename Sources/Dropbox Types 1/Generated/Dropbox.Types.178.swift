import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperPaperDocPermissionLevelViewAndComment: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.PaperPaperDocPermissionLevelViewAndComment.Tag

        public init() {
            self.tag = .viewAndComment
        }

        private init(tag: Dropbox.PaperPaperDocPermissionLevelViewAndComment.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.PaperPaperDocPermissionLevelViewAndComment.Tag {
    public var description: String { rawValue }
}

extension Dropbox.PaperPaperDocPermissionLevelViewAndComment {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case viewAndComment = "view_and_comment"
    }
}
