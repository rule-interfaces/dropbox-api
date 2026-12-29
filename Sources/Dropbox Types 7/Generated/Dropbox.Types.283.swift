import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsReplaySharingPolicyChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsReplaySharingPolicyChangedDetails.Tag
        public var newValue: Dropbox.TeamLogReplaySharingPolicy
        public var previousValue: Dropbox.TeamLogReplaySharingPolicy

        public init(newValue: Dropbox.TeamLogReplaySharingPolicy, previousValue: Dropbox.TeamLogReplaySharingPolicy) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .replaySharingPolicyChangedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsReplaySharingPolicyChangedDetails.Tag, newValue: Dropbox.TeamLogReplaySharingPolicy, previousValue: Dropbox.TeamLogReplaySharingPolicy) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsReplaySharingPolicyChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsReplaySharingPolicyChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case replaySharingPolicyChangedDetails = "replay_sharing_policy_changed_details"
    }
}
