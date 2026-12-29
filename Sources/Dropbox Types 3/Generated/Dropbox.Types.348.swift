import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgStartedEnterpriseAdminSession: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgStartedEnterpriseAdminSession.Tag

        public init() {
            self.tag = .startedEnterpriseAdminSession
        }

        private init(tag: Dropbox.TeamLogEventTypeArgStartedEnterpriseAdminSession.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgStartedEnterpriseAdminSession.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgStartedEnterpriseAdminSession {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case startedEnterpriseAdminSession = "started_enterprise_admin_session"
    }
}
