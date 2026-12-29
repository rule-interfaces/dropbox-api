import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_6
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsEndedEnterpriseAdminSessionDeprecatedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsEndedEnterpriseAdminSessionDeprecatedDetails.Tag
        public var federationExtraDetails: Dropbox.TeamLogFedExtraDetails

        public init(federationExtraDetails: Dropbox.TeamLogFedExtraDetails) {
            self.federationExtraDetails = federationExtraDetails
            self.tag = .endedEnterpriseAdminSessionDeprecatedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsEndedEnterpriseAdminSessionDeprecatedDetails.Tag, federationExtraDetails: Dropbox.TeamLogFedExtraDetails) {
            self.tag = tag
            self.federationExtraDetails = federationExtraDetails
        }
    }
}

extension Dropbox.TeamLogEventDetailsEndedEnterpriseAdminSessionDeprecatedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsEndedEnterpriseAdminSessionDeprecatedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case endedEnterpriseAdminSessionDeprecatedDetails = "ended_enterprise_admin_session_deprecated_details"
    }
}
