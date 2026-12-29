import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingFolderActionInviteEditor: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingFolderActionInviteEditor.Tag

        public init() {
            self.tag = .inviteEditor
        }

        private init(tag: Dropbox.SharingFolderActionInviteEditor.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingFolderActionInviteEditor.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingFolderActionInviteEditor {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inviteEditor = "invite_editor"
    }
}
