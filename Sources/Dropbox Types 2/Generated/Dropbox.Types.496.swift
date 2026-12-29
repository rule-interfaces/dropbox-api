public import Coder
import Coder_Macros
public import Dropbox_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharedLinkRemoveExpiryDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedLinkRemoveExpiryDetails.Tag
        public var previousValue: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(previousValue: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.previousValue = previousValue
            self.tag = .sharedLinkRemoveExpiryDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSharedLinkRemoveExpiryDetails.Tag, previousValue: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.tag = tag
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedLinkRemoveExpiryDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedLinkRemoveExpiryDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedLinkRemoveExpiryDetails = "shared_link_remove_expiry_details"
    }
}
