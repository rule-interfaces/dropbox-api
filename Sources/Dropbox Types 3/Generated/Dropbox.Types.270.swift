import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgTeamFolderSpaceLimitsChangeNotificationTarget: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgTeamFolderSpaceLimitsChangeNotificationTarget.Tag

        public init() {
            self.tag = .teamFolderSpaceLimitsChangeNotificationTarget
        }

        private init(tag: Dropbox.TeamLogEventTypeArgTeamFolderSpaceLimitsChangeNotificationTarget.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgTeamFolderSpaceLimitsChangeNotificationTarget.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgTeamFolderSpaceLimitsChangeNotificationTarget {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamFolderSpaceLimitsChangeNotificationTarget = "team_folder_space_limits_change_notification_target"
    }
}
