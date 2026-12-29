import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsFileLockingPolicyChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsFileLockingPolicyChangedDetails.Tag
        public var newValue: Dropbox.TeamPoliciesFileLockingPolicyState
        public var previousValue: Dropbox.TeamPoliciesFileLockingPolicyState

        public init(newValue: Dropbox.TeamPoliciesFileLockingPolicyState, previousValue: Dropbox.TeamPoliciesFileLockingPolicyState) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .fileLockingPolicyChangedDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsFileLockingPolicyChangedDetails.Tag,
            newValue: Dropbox.TeamPoliciesFileLockingPolicyState,
            previousValue: Dropbox.TeamPoliciesFileLockingPolicyState
        ) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsFileLockingPolicyChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsFileLockingPolicyChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileLockingPolicyChangedDetails = "file_locking_policy_changed_details"
    }
}
