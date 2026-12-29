import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogPaperDownloadFormatPdf: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogPaperDownloadFormatPdf.Tag

        public init() {
            self.tag = .pdf
        }

        private init(tag: Dropbox.TeamLogPaperDownloadFormatPdf.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogPaperDownloadFormatPdf.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogPaperDownloadFormatPdf {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pdf
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogProtectReportCategoryOverview: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogProtectReportCategoryOverview.Tag

        public init() {
            self.tag = .overview
        }

        private init(tag: Dropbox.TeamLogProtectReportCategoryOverview.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogProtectReportCategoryOverview.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogProtectReportCategoryOverview {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case overview
    }
}
