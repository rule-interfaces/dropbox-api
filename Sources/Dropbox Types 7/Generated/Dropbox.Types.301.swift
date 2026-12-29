import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSmarterSmartSyncPolicyChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSmarterSmartSyncPolicyChangedDetails.Tag
        public var newValue: Dropbox.TeamPoliciesSmarterSmartSyncPolicyState
        public var previousValue: Dropbox.TeamPoliciesSmarterSmartSyncPolicyState

        public init(newValue: Dropbox.TeamPoliciesSmarterSmartSyncPolicyState, previousValue: Dropbox.TeamPoliciesSmarterSmartSyncPolicyState) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .smarterSmartSyncPolicyChangedDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsSmarterSmartSyncPolicyChangedDetails.Tag,
            newValue: Dropbox.TeamPoliciesSmarterSmartSyncPolicyState,
            previousValue: Dropbox.TeamPoliciesSmarterSmartSyncPolicyState
        ) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsSmarterSmartSyncPolicyChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSmarterSmartSyncPolicyChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case smarterSmartSyncPolicyChangedDetails = "smarter_smart_sync_policy_changed_details"
    }
}
