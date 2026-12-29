import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSharedLinkSettingsRemovePassword: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSharedLinkSettingsRemovePassword.Tag

        public init() {
            self.tag = .sharedLinkSettingsRemovePassword
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSharedLinkSettingsRemovePassword.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSharedLinkSettingsRemovePassword.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSharedLinkSettingsRemovePassword {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedLinkSettingsRemovePassword = "shared_link_settings_remove_password"
    }
}
