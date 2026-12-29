import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamFolderDowngradeDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamFolderDowngradeDetails.Tag
        public var targetAssetIndex: UInt64

        public init(targetAssetIndex: UInt64) {
            self.targetAssetIndex = targetAssetIndex
            self.tag = .teamFolderDowngradeDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTeamFolderDowngradeDetails.Tag, targetAssetIndex: UInt64) {
            self.tag = tag
            self.targetAssetIndex = targetAssetIndex
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamFolderDowngradeDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamFolderDowngradeDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamFolderDowngradeDetails = "team_folder_downgrade_details"
    }
}
