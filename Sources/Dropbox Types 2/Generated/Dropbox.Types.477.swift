public import Coder
import Coder_Macros
public import Dropbox_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharedContentAddLinkExpiryDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedContentAddLinkExpiryDetails.Tag
        public var newValue: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(newValue: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.newValue = newValue
            self.tag = .sharedContentAddLinkExpiryDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSharedContentAddLinkExpiryDetails.Tag, newValue: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.tag = tag
            self.newValue = newValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedContentAddLinkExpiryDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedContentAddLinkExpiryDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentAddLinkExpiryDetails = "shared_content_add_link_expiry_details"
    }
}
