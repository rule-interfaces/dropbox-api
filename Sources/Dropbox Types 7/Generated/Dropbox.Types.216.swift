import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharedLinkSettingsChangeAudienceDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedLinkSettingsChangeAudienceDetails.Tag
        public var newValue: Dropbox.SharingLinkAudience
        public var sharedContentAccessLevel: Dropbox.SharingAccessLevel
        public var previousValue: Dropbox.SharingLinkAudience?
        public var sharedContentLink: String?

        public init(newValue: Dropbox.SharingLinkAudience, sharedContentAccessLevel: Dropbox.SharingAccessLevel, previousValue: Dropbox.SharingLinkAudience? = nil, sharedContentLink: String? = nil) {
            self.newValue = newValue
            self.sharedContentAccessLevel = sharedContentAccessLevel
            self.previousValue = previousValue
            self.sharedContentLink = sharedContentLink
            self.tag = .sharedLinkSettingsChangeAudienceDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsSharedLinkSettingsChangeAudienceDetails.Tag,
            newValue: Dropbox.SharingLinkAudience,
            sharedContentAccessLevel: Dropbox.SharingAccessLevel,
            previousValue: Dropbox.SharingLinkAudience?,
            sharedContentLink: String?
        ) {
            self.tag = tag
            self.newValue = newValue
            self.sharedContentAccessLevel = sharedContentAccessLevel
            self.previousValue = previousValue
            self.sharedContentLink = sharedContentLink
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedLinkSettingsChangeAudienceDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedLinkSettingsChangeAudienceDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedLinkSettingsChangeAudienceDetails = "shared_link_settings_change_audience_details"
    }
}
