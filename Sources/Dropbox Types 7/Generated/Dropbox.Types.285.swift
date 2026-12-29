import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsRewindPolicyChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsRewindPolicyChangedDetails.Tag
        public var newValue: Dropbox.TeamLogRewindPolicy
        public var previousValue: Dropbox.TeamLogRewindPolicy

        public init(newValue: Dropbox.TeamLogRewindPolicy, previousValue: Dropbox.TeamLogRewindPolicy) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .rewindPolicyChangedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsRewindPolicyChangedDetails.Tag, newValue: Dropbox.TeamLogRewindPolicy, previousValue: Dropbox.TeamLogRewindPolicy) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsRewindPolicyChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsRewindPolicyChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rewindPolicyChangedDetails = "rewind_policy_changed_details"
    }
}
