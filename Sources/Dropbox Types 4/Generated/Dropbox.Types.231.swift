import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSsoRemoveCert: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSsoRemoveCert.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .ssoRemoveCert
        }

        private init(tag: Dropbox.TeamLogEventTypeSsoRemoveCert.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSsoRemoveCert.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSsoRemoveCert {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ssoRemoveCert = "sso_remove_cert"
    }
}
