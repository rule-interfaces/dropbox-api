import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeChangedEnterpriseConnectedTeamStatus: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeChangedEnterpriseConnectedTeamStatus.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .changedEnterpriseConnectedTeamStatus
        }

        private init(tag: Dropbox.TeamLogEventTypeChangedEnterpriseConnectedTeamStatus.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeChangedEnterpriseConnectedTeamStatus.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeChangedEnterpriseConnectedTeamStatus {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case changedEnterpriseConnectedTeamStatus = "changed_enterprise_connected_team_status"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeEndedEnterpriseAdminSession: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeEndedEnterpriseAdminSession.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .endedEnterpriseAdminSession
        }

        private init(tag: Dropbox.TeamLogEventTypeEndedEnterpriseAdminSession.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeEndedEnterpriseAdminSession.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeEndedEnterpriseAdminSession {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case endedEnterpriseAdminSession = "ended_enterprise_admin_session"
    }
}
