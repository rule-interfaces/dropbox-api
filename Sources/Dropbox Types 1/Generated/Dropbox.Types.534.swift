import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAdminConsoleAppPolicyDefault: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAdminConsoleAppPolicyDefault.Tag

        public init() {
            self.tag = .`default`
        }

        private init(tag: Dropbox.TeamLogAdminConsoleAppPolicyDefault.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAdminConsoleAppPolicyDefault.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAdminConsoleAppPolicyDefault {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `default`
    }
}
