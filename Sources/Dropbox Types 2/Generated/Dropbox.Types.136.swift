import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgEmailIngestReceiveFile: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgEmailIngestReceiveFile.Tag

        public init() {
            self.tag = .emailIngestReceiveFile
        }

        private init(tag: Dropbox.TeamLogEventTypeArgEmailIngestReceiveFile.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgEmailIngestReceiveFile.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgEmailIngestReceiveFile {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case emailIngestReceiveFile = "email_ingest_receive_file"
    }
}
