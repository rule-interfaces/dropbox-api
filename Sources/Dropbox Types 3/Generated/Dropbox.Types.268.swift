import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgTeamFolderSpaceLimitsChangeCapsType: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgTeamFolderSpaceLimitsChangeCapsType.Tag

        public init() {
            self.tag = .teamFolderSpaceLimitsChangeCapsType
        }

        private init(tag: Dropbox.TeamLogEventTypeArgTeamFolderSpaceLimitsChangeCapsType.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgTeamFolderSpaceLimitsChangeCapsType.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgTeamFolderSpaceLimitsChangeCapsType {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamFolderSpaceLimitsChangeCapsType = "team_folder_space_limits_change_caps_type"
    }
}
