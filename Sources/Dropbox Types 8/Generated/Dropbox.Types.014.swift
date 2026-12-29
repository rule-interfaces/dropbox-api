public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperListUsersOnPaperDocResponse: Hashable, Sendable, JSON.Coded {
        public var cursor: Dropbox.PaperCursor
        public var docOwner: Dropbox.SharingUserInfo
        public var hasMore: Bool
        public var invitees: [Dropbox.PaperInviteeInfoWithPermissionLevel]
        public var users: [Dropbox.PaperUserInfoWithPermissionLevel]

        public init(
            cursor: Dropbox.PaperCursor,
            docOwner: Dropbox.SharingUserInfo,
            hasMore: Bool,
            invitees: [Dropbox.PaperInviteeInfoWithPermissionLevel],
            users: [Dropbox.PaperUserInfoWithPermissionLevel]
        ) {
            self.cursor = cursor
            self.docOwner = docOwner
            self.hasMore = hasMore
            self.invitees = invitees
            self.users = users
        }
    }
}
