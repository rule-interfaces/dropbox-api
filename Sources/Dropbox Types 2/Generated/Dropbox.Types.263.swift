import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgEndedEnterpriseAdminSession: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgEndedEnterpriseAdminSession.Tag

        public init() {
            self.tag = .endedEnterpriseAdminSession
        }

        private init(tag: Dropbox.TeamLogEventTypeArgEndedEnterpriseAdminSession.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgEndedEnterpriseAdminSession.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgEndedEnterpriseAdminSession {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case endedEnterpriseAdminSession = "ended_enterprise_admin_session"
    }
}
