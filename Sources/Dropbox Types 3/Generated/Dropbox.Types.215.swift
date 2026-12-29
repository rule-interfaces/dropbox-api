import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSharedLinkSettingsRemoveExpiration: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSharedLinkSettingsRemoveExpiration.Tag

        public init() {
            self.tag = .sharedLinkSettingsRemoveExpiration
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSharedLinkSettingsRemoveExpiration.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSharedLinkSettingsRemoveExpiration.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSharedLinkSettingsRemoveExpiration {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedLinkSettingsRemoveExpiration = "shared_link_settings_remove_expiration"
    }
}
