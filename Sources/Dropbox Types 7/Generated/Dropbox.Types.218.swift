import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharedLinkSettingsChangePasswordDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedLinkSettingsChangePasswordDetails.Tag
        public var sharedContentAccessLevel: Dropbox.SharingAccessLevel
        public var sharedContentLink: String?

        public init(sharedContentAccessLevel: Dropbox.SharingAccessLevel, sharedContentLink: String? = nil) {
            self.sharedContentAccessLevel = sharedContentAccessLevel
            self.sharedContentLink = sharedContentLink
            self.tag = .sharedLinkSettingsChangePasswordDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSharedLinkSettingsChangePasswordDetails.Tag, sharedContentAccessLevel: Dropbox.SharingAccessLevel, sharedContentLink: String?) {
            self.tag = tag
            self.sharedContentAccessLevel = sharedContentAccessLevel
            self.sharedContentLink = sharedContentLink
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedLinkSettingsChangePasswordDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedLinkSettingsChangePasswordDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedLinkSettingsChangePasswordDetails = "shared_link_settings_change_password_details"
    }
}
