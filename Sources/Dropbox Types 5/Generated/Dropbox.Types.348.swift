import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPoliciesPasswordStrengthPolicyMinimalRequirements: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamPoliciesPasswordStrengthPolicyMinimalRequirements.Tag

        public init() {
            self.tag = .minimalRequirements
        }

        private init(tag: Dropbox.TeamPoliciesPasswordStrengthPolicyMinimalRequirements.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamPoliciesPasswordStrengthPolicyMinimalRequirements.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamPoliciesPasswordStrengthPolicyMinimalRequirements {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case minimalRequirements = "minimal_requirements"
    }
}
