import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogClassificationPolicyEnumWrapperEnabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogClassificationPolicyEnumWrapperEnabled.Tag

        public init() {
            self.tag = .enabled
        }

        private init(tag: Dropbox.TeamLogClassificationPolicyEnumWrapperEnabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogClassificationPolicyEnumWrapperEnabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogClassificationPolicyEnumWrapperEnabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enabled
    }
}
