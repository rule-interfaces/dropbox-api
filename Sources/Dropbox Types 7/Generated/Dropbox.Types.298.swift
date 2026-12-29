import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsShowcaseChangeExternalSharingPolicyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsShowcaseChangeExternalSharingPolicyDetails.Tag
        public var newValue: Dropbox.TeamLogShowcaseExternalSharingPolicy
        public var previousValue: Dropbox.TeamLogShowcaseExternalSharingPolicy

        public init(newValue: Dropbox.TeamLogShowcaseExternalSharingPolicy, previousValue: Dropbox.TeamLogShowcaseExternalSharingPolicy) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .showcaseChangeExternalSharingPolicyDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsShowcaseChangeExternalSharingPolicyDetails.Tag,
            newValue: Dropbox.TeamLogShowcaseExternalSharingPolicy,
            previousValue: Dropbox.TeamLogShowcaseExternalSharingPolicy
        ) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsShowcaseChangeExternalSharingPolicyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsShowcaseChangeExternalSharingPolicyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case showcaseChangeExternalSharingPolicyDetails = "showcase_change_external_sharing_policy_details"
    }
}
