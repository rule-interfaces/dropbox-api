import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPoliciesPaperEnabledPolicyDisabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamPoliciesPaperEnabledPolicyDisabled.Tag

        public init() {
            self.tag = .disabled
        }

        private init(tag: Dropbox.TeamPoliciesPaperEnabledPolicyDisabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamPoliciesPaperEnabledPolicyDisabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamPoliciesPaperEnabledPolicyDisabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case disabled
    }
}
