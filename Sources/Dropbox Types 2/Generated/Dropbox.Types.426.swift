import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsProtectPolicyDeactivatedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsProtectPolicyDeactivatedDetails.Tag
        public var policyId: String

        public init(policyId: String) {
            self.policyId = policyId
            self.tag = .protectPolicyDeactivatedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsProtectPolicyDeactivatedDetails.Tag, policyId: String) {
            self.tag = tag
            self.policyId = policyId
        }
    }
}

extension Dropbox.TeamLogEventDetailsProtectPolicyDeactivatedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsProtectPolicyDeactivatedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectPolicyDeactivatedDetails = "protect_policy_deactivated_details"
    }
}
