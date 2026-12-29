import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSharedContentChangeLinkPassword: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSharedContentChangeLinkPassword.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sharedContentChangeLinkPassword
        }

        private init(tag: Dropbox.TeamLogEventTypeSharedContentChangeLinkPassword.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSharedContentChangeLinkPassword.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSharedContentChangeLinkPassword {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentChangeLinkPassword = "shared_content_change_link_password"
    }
}
