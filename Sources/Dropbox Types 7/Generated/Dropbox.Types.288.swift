import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSendForSignaturePolicyChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSendForSignaturePolicyChangedDetails.Tag
        public var newValue: Dropbox.TeamLogSendForSignaturePolicy
        public var previousValue: Dropbox.TeamLogSendForSignaturePolicy

        public init(newValue: Dropbox.TeamLogSendForSignaturePolicy, previousValue: Dropbox.TeamLogSendForSignaturePolicy) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .sendForSignaturePolicyChangedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSendForSignaturePolicyChangedDetails.Tag, newValue: Dropbox.TeamLogSendForSignaturePolicy, previousValue: Dropbox.TeamLogSendForSignaturePolicy) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsSendForSignaturePolicyChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSendForSignaturePolicyChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendForSignaturePolicyChangedDetails = "send_for_signature_policy_changed_details"
    }
}
