import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingMemberActionMakeViewerNoComment: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingMemberActionMakeViewerNoComment.Tag

        public init() {
            self.tag = .makeViewerNoComment
        }

        private init(tag: Dropbox.SharingMemberActionMakeViewerNoComment.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingMemberActionMakeViewerNoComment.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingMemberActionMakeViewerNoComment {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case makeViewerNoComment = "make_viewer_no_comment"
    }
}
