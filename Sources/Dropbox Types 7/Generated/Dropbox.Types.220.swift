import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharedLinkSettingsRemovePasswordDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedLinkSettingsRemovePasswordDetails.Tag
        public var sharedContentAccessLevel: Dropbox.SharingAccessLevel
        public var sharedContentLink: String?

        public init(sharedContentAccessLevel: Dropbox.SharingAccessLevel, sharedContentLink: String? = nil) {
            self.sharedContentAccessLevel = sharedContentAccessLevel
            self.sharedContentLink = sharedContentLink
            self.tag = .sharedLinkSettingsRemovePasswordDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSharedLinkSettingsRemovePasswordDetails.Tag, sharedContentAccessLevel: Dropbox.SharingAccessLevel, sharedContentLink: String?) {
            self.tag = tag
            self.sharedContentAccessLevel = sharedContentAccessLevel
            self.sharedContentLink = sharedContentLink
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedLinkSettingsRemovePasswordDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedLinkSettingsRemovePasswordDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedLinkSettingsRemovePasswordDetails = "shared_link_settings_remove_password_details"
    }
}
