import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeMediaHubSharedLinkRevoked: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeMediaHubSharedLinkRevoked.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .mediaHubSharedLinkRevoked
        }

        private init(tag: Dropbox.TeamLogEventTypeMediaHubSharedLinkRevoked.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeMediaHubSharedLinkRevoked.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeMediaHubSharedLinkRevoked {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mediaHubSharedLinkRevoked = "media_hub_shared_link_revoked"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeNoteAclInviteOnly: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeNoteAclInviteOnly.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .noteAclInviteOnly
        }

        private init(tag: Dropbox.TeamLogEventTypeNoteAclInviteOnly.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeNoteAclInviteOnly.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeNoteAclInviteOnly {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noteAclInviteOnly = "note_acl_invite_only"
    }
}
