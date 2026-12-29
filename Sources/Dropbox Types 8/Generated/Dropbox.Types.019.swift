public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingGetSharedLinksResult: Hashable, Sendable, JSON.Coded {
        public var links: [Dropbox.SharingLinkMetadata]

        public init(links: [Dropbox.SharingLinkMetadata]) {
            self.links = links
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingSharedFileMembers: Hashable, Sendable, JSON.Coded {
        public var groups: [Dropbox.SharingGroupMembershipInfo]
        public var invitees: [Dropbox.SharingInviteeMembershipInfo]
        public var users: [Dropbox.SharingUserFileMembershipInfo]
        public var cursor: String?

        public init(groups: [Dropbox.SharingGroupMembershipInfo], invitees: [Dropbox.SharingInviteeMembershipInfo], users: [Dropbox.SharingUserFileMembershipInfo], cursor: String? = nil) {
            self.groups = groups
            self.invitees = invitees
            self.users = users
            self.cursor = cursor
        }
    }
}
