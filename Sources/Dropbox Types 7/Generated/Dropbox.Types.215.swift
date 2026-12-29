import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharedLinkSettingsAllowDownloadEnabledDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedLinkSettingsAllowDownloadEnabledDetails.Tag
        public var sharedContentAccessLevel: Dropbox.SharingAccessLevel
        public var sharedContentLink: String?

        public init(sharedContentAccessLevel: Dropbox.SharingAccessLevel, sharedContentLink: String? = nil) {
            self.sharedContentAccessLevel = sharedContentAccessLevel
            self.sharedContentLink = sharedContentLink
            self.tag = .sharedLinkSettingsAllowDownloadEnabledDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSharedLinkSettingsAllowDownloadEnabledDetails.Tag, sharedContentAccessLevel: Dropbox.SharingAccessLevel, sharedContentLink: String?) {
            self.tag = tag
            self.sharedContentAccessLevel = sharedContentAccessLevel
            self.sharedContentLink = sharedContentLink
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedLinkSettingsAllowDownloadEnabledDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedLinkSettingsAllowDownloadEnabledDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedLinkSettingsAllowDownloadEnabledDetails = "shared_link_settings_allow_download_enabled_details"
    }
}
