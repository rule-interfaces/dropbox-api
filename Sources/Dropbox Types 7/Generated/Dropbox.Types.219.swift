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
    public struct TeamLogEventDetailsSharedLinkSettingsRemoveExpirationDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedLinkSettingsRemoveExpirationDetails.Tag
        public var sharedContentAccessLevel: Dropbox.SharingAccessLevel
        public var previousValue: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sharedContentLink: String?

        public init(sharedContentAccessLevel: Dropbox.SharingAccessLevel, previousValue: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, sharedContentLink: String? = nil) {
            self.sharedContentAccessLevel = sharedContentAccessLevel
            self.previousValue = previousValue
            self.sharedContentLink = sharedContentLink
            self.tag = .sharedLinkSettingsRemoveExpirationDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsSharedLinkSettingsRemoveExpirationDetails.Tag,
            sharedContentAccessLevel: Dropbox.SharingAccessLevel,
            previousValue: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            sharedContentLink: String?
        ) {
            self.tag = tag
            self.sharedContentAccessLevel = sharedContentAccessLevel
            self.previousValue = previousValue
            self.sharedContentLink = sharedContentLink
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedLinkSettingsRemoveExpirationDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedLinkSettingsRemoveExpirationDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedLinkSettingsRemoveExpirationDetails = "shared_link_settings_remove_expiration_details"
    }
}
