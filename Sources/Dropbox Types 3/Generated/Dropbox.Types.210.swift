import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSharedLinkSettingsAllowDownloadDisabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSharedLinkSettingsAllowDownloadDisabled.Tag

        public init() {
            self.tag = .sharedLinkSettingsAllowDownloadDisabled
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSharedLinkSettingsAllowDownloadDisabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSharedLinkSettingsAllowDownloadDisabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSharedLinkSettingsAllowDownloadDisabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedLinkSettingsAllowDownloadDisabled = "shared_link_settings_allow_download_disabled"
    }
}
