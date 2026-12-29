import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSharedContentRemoveLinkPassword: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSharedContentRemoveLinkPassword.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sharedContentRemoveLinkPassword
        }

        private init(tag: Dropbox.TeamLogEventTypeSharedContentRemoveLinkPassword.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSharedContentRemoveLinkPassword.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSharedContentRemoveLinkPassword {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentRemoveLinkPassword = "shared_content_remove_link_password"
    }
}
