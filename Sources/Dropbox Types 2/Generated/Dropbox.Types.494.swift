public import Coder
import Coder_Macros
public import Dropbox_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharedLinkAddExpiryDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedLinkAddExpiryDetails.Tag
        public var newValue: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var isConsolidationAction: Bool?

        public init(newValue: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, isConsolidationAction: Bool? = nil) {
            self.newValue = newValue
            self.isConsolidationAction = isConsolidationAction
            self.tag = .sharedLinkAddExpiryDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSharedLinkAddExpiryDetails.Tag, newValue: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, isConsolidationAction: Bool?) {
            self.tag = tag
            self.newValue = newValue
            self.isConsolidationAction = isConsolidationAction
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedLinkAddExpiryDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedLinkAddExpiryDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedLinkAddExpiryDetails = "shared_link_add_expiry_details"
    }
}
