import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingFolderActionInviteViewer: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingFolderActionInviteViewer.Tag

        public init() {
            self.tag = .inviteViewer
        }

        private init(tag: Dropbox.SharingFolderActionInviteViewer.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingFolderActionInviteViewer.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingFolderActionInviteViewer {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inviteViewer = "invite_viewer"
    }
}
