import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSendExternalSharingPolicyChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSendExternalSharingPolicyChangedDetails.Tag
        public var newValue: Dropbox.TeamLogSendExternalSharingPolicy
        public var previousValue: Dropbox.TeamLogSendExternalSharingPolicy

        public init(newValue: Dropbox.TeamLogSendExternalSharingPolicy, previousValue: Dropbox.TeamLogSendExternalSharingPolicy) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .sendExternalSharingPolicyChangedDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsSendExternalSharingPolicyChangedDetails.Tag,
            newValue: Dropbox.TeamLogSendExternalSharingPolicy,
            previousValue: Dropbox.TeamLogSendExternalSharingPolicy
        ) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsSendExternalSharingPolicyChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSendExternalSharingPolicyChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendExternalSharingPolicyChangedDetails = "send_external_sharing_policy_changed_details"
    }
}
