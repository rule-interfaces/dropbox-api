import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDropboxPasswordsExported: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDropboxPasswordsExported.Tag

        public init() {
            self.tag = .dropboxPasswordsExported
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDropboxPasswordsExported.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDropboxPasswordsExported.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDropboxPasswordsExported {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dropboxPasswordsExported = "dropbox_passwords_exported"
    }
}
