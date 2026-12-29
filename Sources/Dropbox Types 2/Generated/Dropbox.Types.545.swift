import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamFolderSpaceLimitsChangeLimitDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamFolderSpaceLimitsChangeLimitDetails.Tag
        public var newLimitBytes: Int64
        public var previousLimitBytes: Int64?

        public init(newLimitBytes: Int64, previousLimitBytes: Int64? = nil) {
            self.newLimitBytes = newLimitBytes
            self.previousLimitBytes = previousLimitBytes
            self.tag = .teamFolderSpaceLimitsChangeLimitDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTeamFolderSpaceLimitsChangeLimitDetails.Tag, newLimitBytes: Int64, previousLimitBytes: Int64?) {
            self.tag = tag
            self.newLimitBytes = newLimitBytes
            self.previousLimitBytes = previousLimitBytes
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamFolderSpaceLimitsChangeLimitDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamFolderSpaceLimitsChangeLimitDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamFolderSpaceLimitsChangeLimitDetails = "team_folder_space_limits_change_limit_details"
    }
}
