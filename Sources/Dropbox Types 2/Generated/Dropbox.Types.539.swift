import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsFreezeTeamFolderDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsFreezeTeamFolderDetails.Tag

        public init() {
            self.tag = .freezeTeamFolderDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsFreezeTeamFolderDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsFreezeTeamFolderDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsFreezeTeamFolderDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case freezeTeamFolderDetails = "freeze_team_folder_details"
    }
}
