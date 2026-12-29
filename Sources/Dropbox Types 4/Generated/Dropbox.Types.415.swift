import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogProtectReportMetricFoldersPublic: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogProtectReportMetricFoldersPublic.Tag

        public init() {
            self.tag = .foldersPublic
        }

        private init(tag: Dropbox.TeamLogProtectReportMetricFoldersPublic.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogProtectReportMetricFoldersPublic.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogProtectReportMetricFoldersPublic {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case foldersPublic = "folders_public"
    }
}
