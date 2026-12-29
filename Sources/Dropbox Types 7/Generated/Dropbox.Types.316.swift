import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_6
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsStartedEnterpriseAdminSessionDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsStartedEnterpriseAdminSessionDetails.Tag
        public var federationExtraDetails: Dropbox.TeamLogFedExtraDetails

        public init(federationExtraDetails: Dropbox.TeamLogFedExtraDetails) {
            self.federationExtraDetails = federationExtraDetails
            self.tag = .startedEnterpriseAdminSessionDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsStartedEnterpriseAdminSessionDetails.Tag, federationExtraDetails: Dropbox.TeamLogFedExtraDetails) {
            self.tag = tag
            self.federationExtraDetails = federationExtraDetails
        }
    }
}

extension Dropbox.TeamLogEventDetailsStartedEnterpriseAdminSessionDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsStartedEnterpriseAdminSessionDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case startedEnterpriseAdminSessionDetails = "started_enterprise_admin_session_details"
    }
}
