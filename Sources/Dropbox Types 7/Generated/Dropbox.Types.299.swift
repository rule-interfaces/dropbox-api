import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSignExternalSharingPolicyChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSignExternalSharingPolicyChangedDetails.Tag
        public var newValue: Dropbox.TeamLogSignExternalSharingPolicy
        public var previousValue: Dropbox.TeamLogSignExternalSharingPolicy

        public init(newValue: Dropbox.TeamLogSignExternalSharingPolicy, previousValue: Dropbox.TeamLogSignExternalSharingPolicy) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .signExternalSharingPolicyChangedDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsSignExternalSharingPolicyChangedDetails.Tag,
            newValue: Dropbox.TeamLogSignExternalSharingPolicy,
            previousValue: Dropbox.TeamLogSignExternalSharingPolicy
        ) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsSignExternalSharingPolicyChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSignExternalSharingPolicyChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signExternalSharingPolicyChangedDetails = "sign_external_sharing_policy_changed_details"
    }
}
