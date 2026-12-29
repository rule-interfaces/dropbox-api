import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingFileActionInviteViewerNoComment: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingFileActionInviteViewerNoComment.Tag

        public init() {
            self.tag = .inviteViewerNoComment
        }

        private init(tag: Dropbox.SharingFileActionInviteViewerNoComment.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingFileActionInviteViewerNoComment.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingFileActionInviteViewerNoComment {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inviteViewerNoComment = "invite_viewer_no_comment"
    }
}
