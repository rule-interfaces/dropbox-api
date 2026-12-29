import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgShowcaseFileDownload: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgShowcaseFileDownload.Tag

        public init() {
            self.tag = .showcaseFileDownload
        }

        private init(tag: Dropbox.TeamLogEventTypeArgShowcaseFileDownload.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgShowcaseFileDownload.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgShowcaseFileDownload {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case showcaseFileDownload = "showcase_file_download"
    }
}
