import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTfaResetDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTfaResetDetails.Tag

        public init() {
            self.tag = .tfaResetDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTfaResetDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsTfaResetDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTfaResetDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tfaResetDetails = "tfa_reset_details"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsEndedEnterpriseAdminSessionDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsEndedEnterpriseAdminSessionDetails.Tag

        public init() {
            self.tag = .endedEnterpriseAdminSessionDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsEndedEnterpriseAdminSessionDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsEndedEnterpriseAdminSessionDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsEndedEnterpriseAdminSessionDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case endedEnterpriseAdminSessionDetails = "ended_enterprise_admin_session_details"
    }
}
