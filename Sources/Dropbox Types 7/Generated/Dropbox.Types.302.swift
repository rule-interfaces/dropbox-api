import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSmartSyncChangePolicyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSmartSyncChangePolicyDetails.Tag
        public var newValue: Dropbox.TeamPoliciesSmartSyncPolicy?
        public var previousValue: Dropbox.TeamPoliciesSmartSyncPolicy?

        public init(newValue: Dropbox.TeamPoliciesSmartSyncPolicy? = nil, previousValue: Dropbox.TeamPoliciesSmartSyncPolicy? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .smartSyncChangePolicyDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSmartSyncChangePolicyDetails.Tag, newValue: Dropbox.TeamPoliciesSmartSyncPolicy?, previousValue: Dropbox.TeamPoliciesSmartSyncPolicy?) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsSmartSyncChangePolicyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSmartSyncChangePolicyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case smartSyncChangePolicyDetails = "smart_sync_change_policy_details"
    }
}
