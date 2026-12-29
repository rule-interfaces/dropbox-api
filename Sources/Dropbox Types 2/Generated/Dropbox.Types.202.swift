import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgMediaHubProjectTeamDelete: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgMediaHubProjectTeamDelete.Tag

        public init() {
            self.tag = .mediaHubProjectTeamDelete
        }

        private init(tag: Dropbox.TeamLogEventTypeArgMediaHubProjectTeamDelete.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgMediaHubProjectTeamDelete.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgMediaHubProjectTeamDelete {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mediaHubProjectTeamDelete = "media_hub_project_team_delete"
    }
}
