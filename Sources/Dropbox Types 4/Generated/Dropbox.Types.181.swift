import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSharedLinkSettingsChangeExpiration: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSharedLinkSettingsChangeExpiration.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sharedLinkSettingsChangeExpiration
        }

        private init(tag: Dropbox.TeamLogEventTypeSharedLinkSettingsChangeExpiration.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSharedLinkSettingsChangeExpiration.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSharedLinkSettingsChangeExpiration {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedLinkSettingsChangeExpiration = "shared_link_settings_change_expiration"
    }
}
