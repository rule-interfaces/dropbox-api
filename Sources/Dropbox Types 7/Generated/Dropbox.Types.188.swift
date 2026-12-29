import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_4
public import Dropbox_Types_6
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsMediaHubProjectTeamRoleChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsMediaHubProjectTeamRoleChangedDetails.Tag
        public var newRole: Dropbox.TeamLogMediaHubProjectRole
        public var previousRole: Dropbox.TeamLogMediaHubProjectRole
        public var invitee: String?
        public var project: Dropbox.TeamLogMediaHubProjectLogInfo?

        public init(newRole: Dropbox.TeamLogMediaHubProjectRole, previousRole: Dropbox.TeamLogMediaHubProjectRole, invitee: String? = nil, project: Dropbox.TeamLogMediaHubProjectLogInfo? = nil) {
            self.newRole = newRole
            self.previousRole = previousRole
            self.invitee = invitee
            self.project = project
            self.tag = .mediaHubProjectTeamRoleChangedDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsMediaHubProjectTeamRoleChangedDetails.Tag,
            newRole: Dropbox.TeamLogMediaHubProjectRole,
            previousRole: Dropbox.TeamLogMediaHubProjectRole,
            invitee: String?,
            project: Dropbox.TeamLogMediaHubProjectLogInfo?
        ) {
            self.tag = tag
            self.newRole = newRole
            self.previousRole = previousRole
            self.invitee = invitee
            self.project = project
        }
    }
}

extension Dropbox.TeamLogEventDetailsMediaHubProjectTeamRoleChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsMediaHubProjectTeamRoleChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mediaHubProjectTeamRoleChangedDetails = "media_hub_project_team_role_changed_details"
    }
}
