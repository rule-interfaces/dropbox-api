import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPoliciesPaperEnabledPolicyEnabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamPoliciesPaperEnabledPolicyEnabled.Tag

        public init() {
            self.tag = .enabled
        }

        private init(tag: Dropbox.TeamPoliciesPaperEnabledPolicyEnabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamPoliciesPaperEnabledPolicyEnabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamPoliciesPaperEnabledPolicyEnabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enabled
    }
}
