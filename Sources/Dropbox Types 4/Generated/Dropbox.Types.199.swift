import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeShowcaseFileDownload: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeShowcaseFileDownload.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .showcaseFileDownload
        }

        private init(tag: Dropbox.TeamLogEventTypeShowcaseFileDownload.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeShowcaseFileDownload.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeShowcaseFileDownload {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case showcaseFileDownload = "showcase_file_download"
    }
}
