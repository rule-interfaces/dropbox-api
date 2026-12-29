import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSfTeamJoinFromOobLinkDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSfTeamJoinFromOobLinkDetails.Tag
        public var originalFolderName: String
        public var targetAssetIndex: UInt64
        public var sharingPermission: String?
        public var tokenKey: String?

        public init(originalFolderName: String, targetAssetIndex: UInt64, sharingPermission: String? = nil, tokenKey: String? = nil) {
            self.originalFolderName = originalFolderName
            self.targetAssetIndex = targetAssetIndex
            self.sharingPermission = sharingPermission
            self.tokenKey = tokenKey
            self.tag = .sfTeamJoinFromOobLinkDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSfTeamJoinFromOobLinkDetails.Tag, originalFolderName: String, targetAssetIndex: UInt64, sharingPermission: String?, tokenKey: String?) {
            self.tag = tag
            self.originalFolderName = originalFolderName
            self.targetAssetIndex = targetAssetIndex
            self.sharingPermission = sharingPermission
            self.tokenKey = tokenKey
        }
    }
}

extension Dropbox.TeamLogEventDetailsSfTeamJoinFromOobLinkDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSfTeamJoinFromOobLinkDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sfTeamJoinFromOobLinkDetails = "sf_team_join_from_oob_link_details"
    }
}
