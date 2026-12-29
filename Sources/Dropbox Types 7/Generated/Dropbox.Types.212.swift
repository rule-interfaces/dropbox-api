public import Coder
import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharedLinkSettingsAddExpirationDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedLinkSettingsAddExpirationDetails.Tag
        public var sharedContentAccessLevel: Dropbox.SharingAccessLevel
        public var newValue: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sharedContentLink: String?

        public init(sharedContentAccessLevel: Dropbox.SharingAccessLevel, newValue: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, sharedContentLink: String? = nil) {
            self.sharedContentAccessLevel = sharedContentAccessLevel
            self.newValue = newValue
            self.sharedContentLink = sharedContentLink
            self.tag = .sharedLinkSettingsAddExpirationDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsSharedLinkSettingsAddExpirationDetails.Tag,
            sharedContentAccessLevel: Dropbox.SharingAccessLevel,
            newValue: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            sharedContentLink: String?
        ) {
            self.tag = tag
            self.sharedContentAccessLevel = sharedContentAccessLevel
            self.newValue = newValue
            self.sharedContentLink = sharedContentLink
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedLinkSettingsAddExpirationDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedLinkSettingsAddExpirationDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedLinkSettingsAddExpirationDetails = "shared_link_settings_add_expiration_details"
    }
}
