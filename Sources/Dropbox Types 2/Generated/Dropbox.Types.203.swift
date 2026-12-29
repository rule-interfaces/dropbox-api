import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgMediaHubProjectTeamRoleChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgMediaHubProjectTeamRoleChanged.Tag

        public init() {
            self.tag = .mediaHubProjectTeamRoleChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeArgMediaHubProjectTeamRoleChanged.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgMediaHubProjectTeamRoleChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgMediaHubProjectTeamRoleChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mediaHubProjectTeamRoleChanged = "media_hub_project_team_role_changed"
    }
}
