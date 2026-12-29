public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperListUsersOnFolderResponse: Hashable, Sendable, JSON.Coded {
        public var cursor: Dropbox.PaperCursor
        public var hasMore: Bool
        public var invitees: [Dropbox.SharingInviteeInfo]
        public var users: [Dropbox.SharingUserInfo]

        public init(cursor: Dropbox.PaperCursor, hasMore: Bool, invitees: [Dropbox.SharingInviteeInfo], users: [Dropbox.SharingUserInfo]) {
            self.cursor = cursor
            self.hasMore = hasMore
            self.invitees = invitees
            self.users = users
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperSharingPolicy: Hashable, Sendable, JSON.Coded {
        public var publicSharingPolicy: Dropbox.PaperSharingPublicPolicyType?
        public var teamSharingPolicy: Dropbox.PaperSharingTeamPolicyType?

        public init(publicSharingPolicy: Dropbox.PaperSharingPublicPolicyType? = nil, teamSharingPolicy: Dropbox.PaperSharingTeamPolicyType? = nil) {
            self.publicSharingPolicy = publicSharingPolicy
            self.teamSharingPolicy = teamSharingPolicy
        }
    }
}
