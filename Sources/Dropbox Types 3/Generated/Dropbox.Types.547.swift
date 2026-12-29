import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeMediaHubProjectTeamAdd: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeMediaHubProjectTeamAdd.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .mediaHubProjectTeamAdd
        }

        private init(tag: Dropbox.TeamLogEventTypeMediaHubProjectTeamAdd.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeMediaHubProjectTeamAdd.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeMediaHubProjectTeamAdd {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mediaHubProjectTeamAdd = "media_hub_project_team_add"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeMediaHubProjectTeamDelete: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeMediaHubProjectTeamDelete.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .mediaHubProjectTeamDelete
        }

        private init(tag: Dropbox.TeamLogEventTypeMediaHubProjectTeamDelete.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeMediaHubProjectTeamDelete.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeMediaHubProjectTeamDelete {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mediaHubProjectTeamDelete = "media_hub_project_team_delete"
    }
}
