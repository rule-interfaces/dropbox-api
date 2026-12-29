import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgTeamFolderSpaceLimitsChangeLimit: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgTeamFolderSpaceLimitsChangeLimit.Tag

        public init() {
            self.tag = .teamFolderSpaceLimitsChangeLimit
        }

        private init(tag: Dropbox.TeamLogEventTypeArgTeamFolderSpaceLimitsChangeLimit.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgTeamFolderSpaceLimitsChangeLimit.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgTeamFolderSpaceLimitsChangeLimit {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamFolderSpaceLimitsChangeLimit = "team_folder_space_limits_change_limit"
    }
}
