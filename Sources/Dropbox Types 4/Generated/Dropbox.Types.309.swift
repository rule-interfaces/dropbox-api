import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeTfaAddSecurityKey: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeTfaAddSecurityKey.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .tfaAddSecurityKey
        }

        private init(tag: Dropbox.TeamLogEventTypeTfaAddSecurityKey.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeTfaAddSecurityKey.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeTfaAddSecurityKey {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tfaAddSecurityKey = "tfa_add_security_key"
    }
}
