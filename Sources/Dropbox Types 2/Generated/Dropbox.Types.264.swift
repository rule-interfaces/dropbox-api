import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgEndedEnterpriseAdminSessionDeprecated: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgEndedEnterpriseAdminSessionDeprecated.Tag

        public init() {
            self.tag = .endedEnterpriseAdminSessionDeprecated
        }

        private init(tag: Dropbox.TeamLogEventTypeArgEndedEnterpriseAdminSessionDeprecated.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgEndedEnterpriseAdminSessionDeprecated.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgEndedEnterpriseAdminSessionDeprecated {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case endedEnterpriseAdminSessionDeprecated = "ended_enterprise_admin_session_deprecated"
    }
}
