import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSfTeamGrantAccessDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSfTeamGrantAccessDetails.Tag
        public var originalFolderName: String
        public var targetAssetIndex: UInt64

        public init(originalFolderName: String, targetAssetIndex: UInt64) {
            self.originalFolderName = originalFolderName
            self.targetAssetIndex = targetAssetIndex
            self.tag = .sfTeamGrantAccessDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSfTeamGrantAccessDetails.Tag, originalFolderName: String, targetAssetIndex: UInt64) {
            self.tag = tag
            self.originalFolderName = originalFolderName
            self.targetAssetIndex = targetAssetIndex
        }
    }
}

extension Dropbox.TeamLogEventDetailsSfTeamGrantAccessDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSfTeamGrantAccessDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sfTeamGrantAccessDetails = "sf_team_grant_access_details"
    }
}
