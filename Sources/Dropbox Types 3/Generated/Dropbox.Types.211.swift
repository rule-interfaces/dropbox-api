import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSharedLinkSettingsAllowDownloadEnabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSharedLinkSettingsAllowDownloadEnabled.Tag

        public init() {
            self.tag = .sharedLinkSettingsAllowDownloadEnabled
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSharedLinkSettingsAllowDownloadEnabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSharedLinkSettingsAllowDownloadEnabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSharedLinkSettingsAllowDownloadEnabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedLinkSettingsAllowDownloadEnabled = "shared_link_settings_allow_download_enabled"
    }
}
