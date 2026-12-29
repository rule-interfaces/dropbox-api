import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharedContentChangeLinkAudienceDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedContentChangeLinkAudienceDetails.Tag
        public var newValue: Dropbox.SharingLinkAudience
        public var previousValue: Dropbox.SharingLinkAudience?

        public init(newValue: Dropbox.SharingLinkAudience, previousValue: Dropbox.SharingLinkAudience? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .sharedContentChangeLinkAudienceDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSharedContentChangeLinkAudienceDetails.Tag, newValue: Dropbox.SharingLinkAudience, previousValue: Dropbox.SharingLinkAudience?) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedContentChangeLinkAudienceDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedContentChangeLinkAudienceDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentChangeLinkAudienceDetails = "shared_content_change_link_audience_details"
    }
}
