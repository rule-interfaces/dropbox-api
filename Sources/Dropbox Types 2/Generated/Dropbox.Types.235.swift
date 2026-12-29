import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDropboxPasswordsPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDropboxPasswordsPolicyChanged.Tag

        public init() {
            self.tag = .dropboxPasswordsPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDropboxPasswordsPolicyChanged.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDropboxPasswordsPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDropboxPasswordsPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dropboxPasswordsPolicyChanged = "dropbox_passwords_policy_changed"
    }
}
