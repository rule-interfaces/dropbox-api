import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharedLinkSettingsAddPasswordDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedLinkSettingsAddPasswordDetails.Tag
        public var sharedContentAccessLevel: Dropbox.SharingAccessLevel
        public var sharedContentLink: String?

        public init(sharedContentAccessLevel: Dropbox.SharingAccessLevel, sharedContentLink: String? = nil) {
            self.sharedContentAccessLevel = sharedContentAccessLevel
            self.sharedContentLink = sharedContentLink
            self.tag = .sharedLinkSettingsAddPasswordDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSharedLinkSettingsAddPasswordDetails.Tag, sharedContentAccessLevel: Dropbox.SharingAccessLevel, sharedContentLink: String?) {
            self.tag = tag
            self.sharedContentAccessLevel = sharedContentAccessLevel
            self.sharedContentLink = sharedContentLink
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedLinkSettingsAddPasswordDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedLinkSettingsAddPasswordDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedLinkSettingsAddPasswordDetails = "shared_link_settings_add_password_details"
    }
}
