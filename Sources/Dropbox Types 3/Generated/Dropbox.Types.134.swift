import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgNoteAclLink: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgNoteAclLink.Tag

        public init() {
            self.tag = .noteAclLink
        }

        private init(tag: Dropbox.TeamLogEventTypeArgNoteAclLink.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgNoteAclLink.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgNoteAclLink {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noteAclLink = "note_acl_link"
    }
}
