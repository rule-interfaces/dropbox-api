import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSharedLinkSettingsAllowDownloadEnabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSharedLinkSettingsAllowDownloadEnabled.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sharedLinkSettingsAllowDownloadEnabled
        }

        private init(tag: Dropbox.TeamLogEventTypeSharedLinkSettingsAllowDownloadEnabled.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSharedLinkSettingsAllowDownloadEnabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSharedLinkSettingsAllowDownloadEnabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedLinkSettingsAllowDownloadEnabled = "shared_link_settings_allow_download_enabled"
    }
}
