import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogProtectReportMetricFoldersCompany: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogProtectReportMetricFoldersCompany.Tag

        public init() {
            self.tag = .foldersCompany
        }

        private init(tag: Dropbox.TeamLogProtectReportMetricFoldersCompany.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogProtectReportMetricFoldersCompany.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogProtectReportMetricFoldersCompany {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case foldersCompany = "folders_company"
    }
}
