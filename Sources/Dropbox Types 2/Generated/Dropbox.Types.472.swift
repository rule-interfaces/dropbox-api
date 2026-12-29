import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSfTeamInviteDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSfTeamInviteDetails.Tag
        public var originalFolderName: String
        public var targetAssetIndex: UInt64
        public var sharingPermission: String?

        public init(originalFolderName: String, targetAssetIndex: UInt64, sharingPermission: String? = nil) {
            self.originalFolderName = originalFolderName
            self.targetAssetIndex = targetAssetIndex
            self.sharingPermission = sharingPermission
            self.tag = .sfTeamInviteDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSfTeamInviteDetails.Tag, originalFolderName: String, targetAssetIndex: UInt64, sharingPermission: String?) {
            self.tag = tag
            self.originalFolderName = originalFolderName
            self.targetAssetIndex = targetAssetIndex
            self.sharingPermission = sharingPermission
        }
    }
}

extension Dropbox.TeamLogEventDetailsSfTeamInviteDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSfTeamInviteDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sfTeamInviteDetails = "sf_team_invite_details"
    }
}
