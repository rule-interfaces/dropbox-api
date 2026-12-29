import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDropboxPasswordsExported: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDropboxPasswordsExported.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .dropboxPasswordsExported
        }

        private init(tag: Dropbox.TeamLogEventTypeDropboxPasswordsExported.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDropboxPasswordsExported.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDropboxPasswordsExported {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dropboxPasswordsExported = "dropbox_passwords_exported"
    }
}
