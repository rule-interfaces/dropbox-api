import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsProtectPolicyActivatedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsProtectPolicyActivatedDetails.Tag
        public var policyId: String

        public init(policyId: String) {
            self.policyId = policyId
            self.tag = .protectPolicyActivatedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsProtectPolicyActivatedDetails.Tag, policyId: String) {
            self.tag = tag
            self.policyId = policyId
        }
    }
}

extension Dropbox.TeamLogEventDetailsProtectPolicyActivatedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsProtectPolicyActivatedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectPolicyActivatedDetails = "protect_policy_activated_details"
    }
}
