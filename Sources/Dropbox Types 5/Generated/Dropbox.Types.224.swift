import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsMediaHubProjectTeamDeleteDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsMediaHubProjectTeamDeleteDetails.Tag
        public var invitee: String?
        public var project: Dropbox.TeamLogMediaHubProjectLogInfo?

        public init(invitee: String? = nil, project: Dropbox.TeamLogMediaHubProjectLogInfo? = nil) {
            self.invitee = invitee
            self.project = project
            self.tag = .mediaHubProjectTeamDeleteDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsMediaHubProjectTeamDeleteDetails.Tag, invitee: String?, project: Dropbox.TeamLogMediaHubProjectLogInfo?) {
            self.tag = tag
            self.invitee = invitee
            self.project = project
        }
    }
}

extension Dropbox.TeamLogEventDetailsMediaHubProjectTeamDeleteDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsMediaHubProjectTeamDeleteDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mediaHubProjectTeamDeleteDetails = "media_hub_project_team_delete_details"
    }
}
