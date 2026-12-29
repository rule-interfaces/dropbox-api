import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingFileActionInviteViewer: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingFileActionInviteViewer.Tag

        public init() {
            self.tag = .inviteViewer
        }

        private init(tag: Dropbox.SharingFileActionInviteViewer.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingFileActionInviteViewer.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingFileActionInviteViewer {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inviteViewer = "invite_viewer"
    }
}
