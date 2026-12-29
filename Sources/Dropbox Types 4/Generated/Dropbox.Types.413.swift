import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogProtectReportMetricFoldersOutside: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogProtectReportMetricFoldersOutside.Tag

        public init() {
            self.tag = .foldersOutside
        }

        private init(tag: Dropbox.TeamLogProtectReportMetricFoldersOutside.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogProtectReportMetricFoldersOutside.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogProtectReportMetricFoldersOutside {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case foldersOutside = "folders_outside"
    }
}
