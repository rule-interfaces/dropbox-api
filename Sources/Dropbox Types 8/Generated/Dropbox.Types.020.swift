public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingListFileMembersBatchResult: Hashable, Sendable, JSON.Coded {
        public var file: String
        public var result: Dropbox.SharingListFileMembersIndividualResult

        public init(file: String, result: Dropbox.SharingListFileMembersIndividualResult) {
            self.file = file
            self.result = result
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingSharedFolderMembers: Hashable, Sendable, JSON.Coded {
        public var groups: [Dropbox.SharingGroupMembershipInfo]
        public var invitees: [Dropbox.SharingInviteeMembershipInfo]
        public var users: [Dropbox.SharingUserMembershipInfo]
        public var cursor: String?

        public init(groups: [Dropbox.SharingGroupMembershipInfo], invitees: [Dropbox.SharingInviteeMembershipInfo], users: [Dropbox.SharingUserMembershipInfo], cursor: String? = nil) {
            self.groups = groups
            self.invitees = invitees
            self.users = users
            self.cursor = cursor
        }
    }
}
