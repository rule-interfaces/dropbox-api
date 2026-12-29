import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSharedContentRemoveLinkPassword: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSharedContentRemoveLinkPassword.Tag

        public init() {
            self.tag = .sharedContentRemoveLinkPassword
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSharedContentRemoveLinkPassword.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSharedContentRemoveLinkPassword.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSharedContentRemoveLinkPassword {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentRemoveLinkPassword = "shared_content_remove_link_password"
    }
}
