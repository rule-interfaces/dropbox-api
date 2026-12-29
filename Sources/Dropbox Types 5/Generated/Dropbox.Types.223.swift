import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsMediaHubProjectTeamAddDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsMediaHubProjectTeamAddDetails.Tag
        public var invitee: String?
        public var project: Dropbox.TeamLogMediaHubProjectLogInfo?

        public init(invitee: String? = nil, project: Dropbox.TeamLogMediaHubProjectLogInfo? = nil) {
            self.invitee = invitee
            self.project = project
            self.tag = .mediaHubProjectTeamAddDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsMediaHubProjectTeamAddDetails.Tag, invitee: String?, project: Dropbox.TeamLogMediaHubProjectLogInfo?) {
            self.tag = tag
            self.invitee = invitee
            self.project = project
        }
    }
}

extension Dropbox.TeamLogEventDetailsMediaHubProjectTeamAddDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsMediaHubProjectTeamAddDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mediaHubProjectTeamAddDetails = "media_hub_project_team_add_details"
    }
}
