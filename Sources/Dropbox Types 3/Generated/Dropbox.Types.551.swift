import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeMediaHubSharedLinkDownloadSettingChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeMediaHubSharedLinkDownloadSettingChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .mediaHubSharedLinkDownloadSettingChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeMediaHubSharedLinkDownloadSettingChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeMediaHubSharedLinkDownloadSettingChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeMediaHubSharedLinkDownloadSettingChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mediaHubSharedLinkDownloadSettingChanged = "media_hub_shared_link_download_setting_changed"
    }
}
