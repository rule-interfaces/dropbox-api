import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSfTeamJoinDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSfTeamJoinDetails.Tag
        public var originalFolderName: String
        public var targetAssetIndex: UInt64

        public init(originalFolderName: String, targetAssetIndex: UInt64) {
            self.originalFolderName = originalFolderName
            self.targetAssetIndex = targetAssetIndex
            self.tag = .sfTeamJoinDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSfTeamJoinDetails.Tag, originalFolderName: String, targetAssetIndex: UInt64) {
            self.tag = tag
            self.originalFolderName = originalFolderName
            self.targetAssetIndex = targetAssetIndex
        }
    }
}

extension Dropbox.TeamLogEventDetailsSfTeamJoinDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSfTeamJoinDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sfTeamJoinDetails = "sf_team_join_details"
    }
}
