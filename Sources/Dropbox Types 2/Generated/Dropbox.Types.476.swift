import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSfTeamUninviteDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSfTeamUninviteDetails.Tag
        public var originalFolderName: String
        public var targetAssetIndex: UInt64

        public init(originalFolderName: String, targetAssetIndex: UInt64) {
            self.originalFolderName = originalFolderName
            self.targetAssetIndex = targetAssetIndex
            self.tag = .sfTeamUninviteDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSfTeamUninviteDetails.Tag, originalFolderName: String, targetAssetIndex: UInt64) {
            self.tag = tag
            self.originalFolderName = originalFolderName
            self.targetAssetIndex = targetAssetIndex
        }
    }
}

extension Dropbox.TeamLogEventDetailsSfTeamUninviteDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSfTeamUninviteDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sfTeamUninviteDetails = "sf_team_uninvite_details"
    }
}
