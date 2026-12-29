import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSharedLinkSettingsRemoveExpiration: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSharedLinkSettingsRemoveExpiration.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sharedLinkSettingsRemoveExpiration
        }

        private init(tag: Dropbox.TeamLogEventTypeSharedLinkSettingsRemoveExpiration.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSharedLinkSettingsRemoveExpiration.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSharedLinkSettingsRemoveExpiration {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedLinkSettingsRemoveExpiration = "shared_link_settings_remove_expiration"
    }
}
