import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamFolderSpaceLimitsChangeCapsTypeDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamFolderSpaceLimitsChangeCapsTypeDetails.Tag
        public var newCapsType: Dropbox.TeamLogTeamFolderSpaceCapsType
        public var previousCapsType: Dropbox.TeamLogTeamFolderSpaceCapsType?

        public init(newCapsType: Dropbox.TeamLogTeamFolderSpaceCapsType, previousCapsType: Dropbox.TeamLogTeamFolderSpaceCapsType? = nil) {
            self.newCapsType = newCapsType
            self.previousCapsType = previousCapsType
            self.tag = .teamFolderSpaceLimitsChangeCapsTypeDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsTeamFolderSpaceLimitsChangeCapsTypeDetails.Tag,
            newCapsType: Dropbox.TeamLogTeamFolderSpaceCapsType,
            previousCapsType: Dropbox.TeamLogTeamFolderSpaceCapsType?
        ) {
            self.tag = tag
            self.newCapsType = newCapsType
            self.previousCapsType = previousCapsType
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamFolderSpaceLimitsChangeCapsTypeDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamFolderSpaceLimitsChangeCapsTypeDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamFolderSpaceLimitsChangeCapsTypeDetails = "team_folder_space_limits_change_caps_type_details"
    }
}
