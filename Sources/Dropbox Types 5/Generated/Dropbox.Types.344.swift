import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPoliciesPaperDeploymentPolicyPartial: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamPoliciesPaperDeploymentPolicyPartial.Tag

        public init() {
            self.tag = .partial
        }

        private init(tag: Dropbox.TeamPoliciesPaperDeploymentPolicyPartial.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamPoliciesPaperDeploymentPolicyPartial.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamPoliciesPaperDeploymentPolicyPartial {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case partial
    }
}
