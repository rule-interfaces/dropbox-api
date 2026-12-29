import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSharedContentChangeLinkPassword: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSharedContentChangeLinkPassword.Tag

        public init() {
            self.tag = .sharedContentChangeLinkPassword
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSharedContentChangeLinkPassword.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSharedContentChangeLinkPassword.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSharedContentChangeLinkPassword {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentChangeLinkPassword = "shared_content_change_link_password"
    }
}
