import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingFileActionInviteEditor: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingFileActionInviteEditor.Tag

        public init() {
            self.tag = .inviteEditor
        }

        private init(tag: Dropbox.SharingFileActionInviteEditor.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingFileActionInviteEditor.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingFileActionInviteEditor {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inviteEditor = "invite_editor"
    }
}
