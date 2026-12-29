import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsProtectPolicyScheduledDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsProtectPolicyScheduledDetails.Tag
        public var policyId: String

        public init(policyId: String) {
            self.policyId = policyId
            self.tag = .protectPolicyScheduledDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsProtectPolicyScheduledDetails.Tag, policyId: String) {
            self.tag = tag
            self.policyId = policyId
        }
    }
}

extension Dropbox.TeamLogEventDetailsProtectPolicyScheduledDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsProtectPolicyScheduledDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectPolicyScheduledDetails = "protect_policy_scheduled_details"
    }
}
