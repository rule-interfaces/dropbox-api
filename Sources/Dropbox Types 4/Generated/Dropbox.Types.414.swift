import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogProtectReportMetricFoldersPersonal: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogProtectReportMetricFoldersPersonal.Tag

        public init() {
            self.tag = .foldersPersonal
        }

        private init(tag: Dropbox.TeamLogProtectReportMetricFoldersPersonal.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogProtectReportMetricFoldersPersonal.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogProtectReportMetricFoldersPersonal {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case foldersPersonal = "folders_personal"
    }
}
