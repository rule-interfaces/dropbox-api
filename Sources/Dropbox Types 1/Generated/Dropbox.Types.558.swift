import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEnterpriseManagedAuthPolicyDisabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEnterpriseManagedAuthPolicyDisabled.Tag

        public init() {
            self.tag = .disabled
        }

        private init(tag: Dropbox.TeamLogEnterpriseManagedAuthPolicyDisabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEnterpriseManagedAuthPolicyDisabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEnterpriseManagedAuthPolicyDisabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case disabled
    }
}
