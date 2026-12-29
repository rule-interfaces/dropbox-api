import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogTopLevelContentPolicyEveryone: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogTopLevelContentPolicyEveryone.Tag

        public init() {
            self.tag = .everyone
        }

        private init(tag: Dropbox.TeamLogTopLevelContentPolicyEveryone.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogTopLevelContentPolicyEveryone.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogTopLevelContentPolicyEveryone {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case everyone
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogPassPolicyAllow: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogPassPolicyAllow.Tag

        public init() {
            self.tag = .allow
        }

        private init(tag: Dropbox.TeamLogPassPolicyAllow.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogPassPolicyAllow.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogPassPolicyAllow {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allow
    }
}
