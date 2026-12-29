import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSharedLinkSettingsAllowDownloadDisabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSharedLinkSettingsAllowDownloadDisabled.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sharedLinkSettingsAllowDownloadDisabled
        }

        private init(tag: Dropbox.TeamLogEventTypeSharedLinkSettingsAllowDownloadDisabled.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSharedLinkSettingsAllowDownloadDisabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSharedLinkSettingsAllowDownloadDisabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedLinkSettingsAllowDownloadDisabled = "shared_link_settings_allow_download_disabled"
    }
}
