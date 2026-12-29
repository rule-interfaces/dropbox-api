import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDashExternalSharingPolicyChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDashExternalSharingPolicyChangedDetails.Tag
        public var newValue: Dropbox.TeamLogDashExternalSharingPolicy
        public var previousValue: Dropbox.TeamLogDashExternalSharingPolicy

        public init(newValue: Dropbox.TeamLogDashExternalSharingPolicy, previousValue: Dropbox.TeamLogDashExternalSharingPolicy) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .dashExternalSharingPolicyChangedDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsDashExternalSharingPolicyChangedDetails.Tag,
            newValue: Dropbox.TeamLogDashExternalSharingPolicy,
            previousValue: Dropbox.TeamLogDashExternalSharingPolicy
        ) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsDashExternalSharingPolicyChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDashExternalSharingPolicyChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashExternalSharingPolicyChangedDetails = "dash_external_sharing_policy_changed_details"
    }
}
