import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingAccessLevelViewerNoComment: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingAccessLevelViewerNoComment.Tag

        public init() {
            self.tag = .viewerNoComment
        }

        private init(tag: Dropbox.SharingAccessLevelViewerNoComment.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingAccessLevelViewerNoComment.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingAccessLevelViewerNoComment {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case viewerNoComment = "viewer_no_comment"
    }
}
