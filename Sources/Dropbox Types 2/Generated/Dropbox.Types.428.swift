import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsProtectPolicyUpdatedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsProtectPolicyUpdatedDetails.Tag
        public var policyId: String

        public init(policyId: String) {
            self.policyId = policyId
            self.tag = .protectPolicyUpdatedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsProtectPolicyUpdatedDetails.Tag, policyId: String) {
            self.tag = tag
            self.policyId = policyId
        }
    }
}

extension Dropbox.TeamLogEventDetailsProtectPolicyUpdatedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsProtectPolicyUpdatedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectPolicyUpdatedDetails = "protect_policy_updated_details"
    }
}
