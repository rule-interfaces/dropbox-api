public import Coder
import Coder_Macros
public import Dropbox_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharedLinkChangeExpiryDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedLinkChangeExpiryDetails.Tag
        public var isConsolidationAction: Bool?
        public var newValue: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var previousValue: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(isConsolidationAction: Bool? = nil, newValue: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, previousValue: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.isConsolidationAction = isConsolidationAction
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .sharedLinkChangeExpiryDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsSharedLinkChangeExpiryDetails.Tag,
            isConsolidationAction: Bool?,
            newValue: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            previousValue: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.tag = tag
            self.isConsolidationAction = isConsolidationAction
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedLinkChangeExpiryDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedLinkChangeExpiryDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedLinkChangeExpiryDetails = "shared_link_change_expiry_details"
    }
}
