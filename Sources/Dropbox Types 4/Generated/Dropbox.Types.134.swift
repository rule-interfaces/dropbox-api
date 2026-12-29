import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSharedContentAddLinkPassword: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSharedContentAddLinkPassword.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sharedContentAddLinkPassword
        }

        private init(tag: Dropbox.TeamLogEventTypeSharedContentAddLinkPassword.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSharedContentAddLinkPassword.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSharedContentAddLinkPassword {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentAddLinkPassword = "shared_content_add_link_password"
    }
}
