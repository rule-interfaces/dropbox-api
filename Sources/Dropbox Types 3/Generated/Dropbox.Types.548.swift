import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeMediaHubProjectTeamRoleChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeMediaHubProjectTeamRoleChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .mediaHubProjectTeamRoleChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeMediaHubProjectTeamRoleChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeMediaHubProjectTeamRoleChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeMediaHubProjectTeamRoleChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mediaHubProjectTeamRoleChanged = "media_hub_project_team_role_changed"
    }
}
