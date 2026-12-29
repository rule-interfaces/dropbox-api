import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogContentDeletionProtectionPolicyOnAboveThreshold: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogContentDeletionProtectionPolicyOnAboveThreshold.Tag

        public init() {
            self.tag = .onAboveThreshold
        }

        private init(tag: Dropbox.TeamLogContentDeletionProtectionPolicyOnAboveThreshold.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogContentDeletionProtectionPolicyOnAboveThreshold.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogContentDeletionProtectionPolicyOnAboveThreshold {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case onAboveThreshold = "on_above_threshold"
    }
}
