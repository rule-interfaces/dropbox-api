import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogClassificationTypePii: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogClassificationTypePii.Tag

        public init() {
            self.tag = .pii
        }

        private init(tag: Dropbox.TeamLogClassificationTypePii.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogClassificationTypePii.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogClassificationTypePii {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pii
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogClassificationPolicyEnumWrapperDisabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogClassificationPolicyEnumWrapperDisabled.Tag

        public init() {
            self.tag = .disabled
        }

        private init(tag: Dropbox.TeamLogClassificationPolicyEnumWrapperDisabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogClassificationPolicyEnumWrapperDisabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogClassificationPolicyEnumWrapperDisabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case disabled
    }
}
