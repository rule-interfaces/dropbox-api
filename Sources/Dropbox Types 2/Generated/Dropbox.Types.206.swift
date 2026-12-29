import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgMediaHubSharedLinkDownloadSettingChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgMediaHubSharedLinkDownloadSettingChanged.Tag

        public init() {
            self.tag = .mediaHubSharedLinkDownloadSettingChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeArgMediaHubSharedLinkDownloadSettingChanged.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgMediaHubSharedLinkDownloadSettingChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgMediaHubSharedLinkDownloadSettingChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mediaHubSharedLinkDownloadSettingChanged = "media_hub_shared_link_download_setting_changed"
    }
}
