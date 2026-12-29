import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingFolderActionInviteViewerNoComment: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingFolderActionInviteViewerNoComment.Tag

        public init() {
            self.tag = .inviteViewerNoComment
        }

        private init(tag: Dropbox.SharingFolderActionInviteViewerNoComment.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingFolderActionInviteViewerNoComment.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingFolderActionInviteViewerNoComment {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inviteViewerNoComment = "invite_viewer_no_comment"
    }
}
