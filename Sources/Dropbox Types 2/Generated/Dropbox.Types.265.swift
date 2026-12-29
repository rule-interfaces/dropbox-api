import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgEnterpriseSettingsLocking: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgEnterpriseSettingsLocking.Tag

        public init() {
            self.tag = .enterpriseSettingsLocking
        }

        private init(tag: Dropbox.TeamLogEventTypeArgEnterpriseSettingsLocking.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgEnterpriseSettingsLocking.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgEnterpriseSettingsLocking {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enterpriseSettingsLocking = "enterprise_settings_locking"
    }
}
