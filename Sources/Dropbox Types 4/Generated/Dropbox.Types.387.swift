import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogPaperAccessTypeViewer: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogPaperAccessTypeViewer.Tag

        public init() {
            self.tag = .viewer
        }

        private init(tag: Dropbox.TeamLogPaperAccessTypeViewer.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogPaperAccessTypeViewer.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogPaperAccessTypeViewer {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case viewer
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogPaperDownloadFormatDocx: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogPaperDownloadFormatDocx.Tag

        public init() {
            self.tag = .docx
        }

        private init(tag: Dropbox.TeamLogPaperDownloadFormatDocx.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogPaperDownloadFormatDocx.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogPaperDownloadFormatDocx {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case docx
    }
}
