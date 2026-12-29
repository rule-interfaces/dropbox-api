import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgGovernancePolicyContentDisposed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgGovernancePolicyContentDisposed.Tag

        public init() {
            self.tag = .governancePolicyContentDisposed
        }

        private init(tag: Dropbox.TeamLogEventTypeArgGovernancePolicyContentDisposed.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgGovernancePolicyContentDisposed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgGovernancePolicyContentDisposed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case governancePolicyContentDisposed = "governance_policy_content_disposed"
    }
}
