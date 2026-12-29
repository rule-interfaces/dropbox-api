import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamFolderSpaceLimitsChangeNotificationTargetDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamFolderSpaceLimitsChangeNotificationTargetDetails.Tag
        public var newTarget: Dropbox.TeamLogTeamFolderNotificationTarget
        public var previousTarget: Dropbox.TeamLogTeamFolderNotificationTarget?

        public init(newTarget: Dropbox.TeamLogTeamFolderNotificationTarget, previousTarget: Dropbox.TeamLogTeamFolderNotificationTarget? = nil) {
            self.newTarget = newTarget
            self.previousTarget = previousTarget
            self.tag = .teamFolderSpaceLimitsChangeNotificationTargetDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsTeamFolderSpaceLimitsChangeNotificationTargetDetails.Tag,
            newTarget: Dropbox.TeamLogTeamFolderNotificationTarget,
            previousTarget: Dropbox.TeamLogTeamFolderNotificationTarget?
        ) {
            self.tag = tag
            self.newTarget = newTarget
            self.previousTarget = previousTarget
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamFolderSpaceLimitsChangeNotificationTargetDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamFolderSpaceLimitsChangeNotificationTargetDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamFolderSpaceLimitsChangeNotificationTargetDetails = "team_folder_space_limits_change_notification_target_details"
    }
}
