import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgFileDownload: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgFileDownload.Tag

        public init() {
            self.tag = .fileDownload
        }

        private init(tag: Dropbox.TeamLogEventTypeArgFileDownload.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgFileDownload.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgFileDownload {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileDownload = "file_download"
    }
}
