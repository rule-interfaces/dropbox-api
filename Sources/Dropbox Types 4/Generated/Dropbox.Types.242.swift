import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeTeamFolderSpaceLimitsChangeNotificationTarget: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeTeamFolderSpaceLimitsChangeNotificationTarget.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .teamFolderSpaceLimitsChangeNotificationTarget
        }

        private init(tag: Dropbox.TeamLogEventTypeTeamFolderSpaceLimitsChangeNotificationTarget.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeTeamFolderSpaceLimitsChangeNotificationTarget.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeTeamFolderSpaceLimitsChangeNotificationTarget {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamFolderSpaceLimitsChangeNotificationTarget = "team_folder_space_limits_change_notification_target"
    }
}
