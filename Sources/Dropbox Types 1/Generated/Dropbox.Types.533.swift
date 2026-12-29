import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAdminConsoleAppPolicyAllow: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAdminConsoleAppPolicyAllow.Tag

        public init() {
            self.tag = .allow
        }

        private init(tag: Dropbox.TeamLogAdminConsoleAppPolicyAllow.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAdminConsoleAppPolicyAllow.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAdminConsoleAppPolicyAllow {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allow
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAdminConsoleAppPolicyBlock: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAdminConsoleAppPolicyBlock.Tag

        public init() {
            self.tag = .block
        }

        private init(tag: Dropbox.TeamLogAdminConsoleAppPolicyBlock.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAdminConsoleAppPolicyBlock.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAdminConsoleAppPolicyBlock {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case block
    }
}
