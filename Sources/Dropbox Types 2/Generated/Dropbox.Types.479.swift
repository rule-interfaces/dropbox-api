public import Coder
import Coder_Macros
public import Dropbox_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharedContentChangeLinkExpiryDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedContentChangeLinkExpiryDetails.Tag
        public var newValue: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var previousValue: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(newValue: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, previousValue: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .sharedContentChangeLinkExpiryDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsSharedContentChangeLinkExpiryDetails.Tag,
            newValue: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            previousValue: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedContentChangeLinkExpiryDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedContentChangeLinkExpiryDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentChangeLinkExpiryDetails = "shared_content_change_link_expiry_details"
    }
}
