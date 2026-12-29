import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPoliciesPaperEnabledPolicyUnspecified: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamPoliciesPaperEnabledPolicyUnspecified.Tag

        public init() {
            self.tag = .unspecified
        }

        private init(tag: Dropbox.TeamPoliciesPaperEnabledPolicyUnspecified.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamPoliciesPaperEnabledPolicyUnspecified.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamPoliciesPaperEnabledPolicyUnspecified {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unspecified
    }
}
