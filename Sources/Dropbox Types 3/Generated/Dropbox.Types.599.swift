import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeEndedEnterpriseAdminSessionDeprecated: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeEndedEnterpriseAdminSessionDeprecated.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .endedEnterpriseAdminSessionDeprecated
        }

        private init(tag: Dropbox.TeamLogEventTypeEndedEnterpriseAdminSessionDeprecated.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeEndedEnterpriseAdminSessionDeprecated.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeEndedEnterpriseAdminSessionDeprecated {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case endedEnterpriseAdminSessionDeprecated = "ended_enterprise_admin_session_deprecated"
    }
}
