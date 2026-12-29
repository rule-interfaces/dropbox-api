public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperInviteeInfoWithPermissionLevel: Hashable, Sendable, JSON.Coded {
        public var invitee: Dropbox.SharingInviteeInfo
        public var permissionLevel: Dropbox.PaperPaperDocPermissionLevel

        public init(invitee: Dropbox.SharingInviteeInfo, permissionLevel: Dropbox.PaperPaperDocPermissionLevel) {
            self.invitee = invitee
            self.permissionLevel = permissionLevel
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperUserInfoWithPermissionLevel: Hashable, Sendable, JSON.Coded {
        public var permissionLevel: Dropbox.PaperPaperDocPermissionLevel
        public var user: Dropbox.SharingUserInfo

        public init(permissionLevel: Dropbox.PaperPaperDocPermissionLevel, user: Dropbox.SharingUserInfo) {
            self.permissionLevel = permissionLevel
            self.user = user
        }
    }
}
