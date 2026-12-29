import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_6
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsChangedEnterpriseAdminRoleDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsChangedEnterpriseAdminRoleDetails.Tag
        public var newValue: Dropbox.TeamLogFedAdminRole
        public var previousValue: Dropbox.TeamLogFedAdminRole
        public var teamName: String

        public init(newValue: Dropbox.TeamLogFedAdminRole, previousValue: Dropbox.TeamLogFedAdminRole, teamName: String) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.teamName = teamName
            self.tag = .changedEnterpriseAdminRoleDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsChangedEnterpriseAdminRoleDetails.Tag, newValue: Dropbox.TeamLogFedAdminRole, previousValue: Dropbox.TeamLogFedAdminRole, teamName: String) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
            self.teamName = teamName
        }
    }
}

extension Dropbox.TeamLogEventDetailsChangedEnterpriseAdminRoleDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsChangedEnterpriseAdminRoleDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case changedEnterpriseAdminRoleDetails = "changed_enterprise_admin_role_details"
    }
}
