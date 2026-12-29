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
    public struct TeamLogEventDetailsSharedLinkSettingsChangeExpirationDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedLinkSettingsChangeExpirationDetails.Tag
        public var sharedContentAccessLevel: Dropbox.SharingAccessLevel
        public var newValue: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var previousValue: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sharedContentLink: String?

        public init(
            sharedContentAccessLevel: Dropbox.SharingAccessLevel,
            newValue: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            previousValue: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sharedContentLink: String? = nil
        ) {
            self.sharedContentAccessLevel = sharedContentAccessLevel
            self.newValue = newValue
            self.previousValue = previousValue
            self.sharedContentLink = sharedContentLink
            self.tag = .sharedLinkSettingsChangeExpirationDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsSharedLinkSettingsChangeExpirationDetails.Tag,
            sharedContentAccessLevel: Dropbox.SharingAccessLevel,
            newValue: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            previousValue: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            sharedContentLink: String?
        ) {
            self.tag = tag
            self.sharedContentAccessLevel = sharedContentAccessLevel
            self.newValue = newValue
            self.previousValue = previousValue
            self.sharedContentLink = sharedContentLink
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedLinkSettingsChangeExpirationDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedLinkSettingsChangeExpirationDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedLinkSettingsChangeExpirationDetails = "shared_link_settings_change_expiration_details"
    }
}
