import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgNoteAclInviteOnly: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgNoteAclInviteOnly.Tag

        public init() {
            self.tag = .noteAclInviteOnly
        }

        private init(tag: Dropbox.TeamLogEventTypeArgNoteAclInviteOnly.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgNoteAclInviteOnly.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgNoteAclInviteOnly {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noteAclInviteOnly = "note_acl_invite_only"
    }
}
