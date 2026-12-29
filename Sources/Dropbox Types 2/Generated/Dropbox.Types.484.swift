public import Coder
import Coder_Macros
public import Dropbox_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharedContentRemoveLinkExpiryDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedContentRemoveLinkExpiryDetails.Tag
        public var previousValue: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(previousValue: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.previousValue = previousValue
            self.tag = .sharedContentRemoveLinkExpiryDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSharedContentRemoveLinkExpiryDetails.Tag, previousValue: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.tag = tag
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedContentRemoveLinkExpiryDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedContentRemoveLinkExpiryDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentRemoveLinkExpiryDetails = "shared_content_remove_link_expiry_details"
    }
}
