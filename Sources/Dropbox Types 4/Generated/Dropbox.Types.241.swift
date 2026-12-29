import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeTeamFolderSpaceLimitsChangeLimit: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeTeamFolderSpaceLimitsChangeLimit.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .teamFolderSpaceLimitsChangeLimit
        }

        private init(tag: Dropbox.TeamLogEventTypeTeamFolderSpaceLimitsChangeLimit.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeTeamFolderSpaceLimitsChangeLimit.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeTeamFolderSpaceLimitsChangeLimit {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamFolderSpaceLimitsChangeLimit = "team_folder_space_limits_change_limit"
    }
}
