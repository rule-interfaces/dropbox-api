import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPoliciesPaperDeploymentPolicyFull: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamPoliciesPaperDeploymentPolicyFull.Tag

        public init() {
            self.tag = .full
        }

        private init(tag: Dropbox.TeamPoliciesPaperDeploymentPolicyFull.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamPoliciesPaperDeploymentPolicyFull.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamPoliciesPaperDeploymentPolicyFull {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case full
    }
}
