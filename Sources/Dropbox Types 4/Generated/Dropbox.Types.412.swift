import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogProtectReportMetricFoldersInternal: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogProtectReportMetricFoldersInternal.Tag

        public init() {
            self.tag = .foldersInternal
        }

        private init(tag: Dropbox.TeamLogProtectReportMetricFoldersInternal.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogProtectReportMetricFoldersInternal.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogProtectReportMetricFoldersInternal {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case foldersInternal = "folders_internal"
    }
}
