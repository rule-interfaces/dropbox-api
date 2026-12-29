import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogProtectReportMetricOtherFolders: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogProtectReportMetricOtherFolders.Tag

        public init() {
            self.tag = .otherFolders
        }

        private init(tag: Dropbox.TeamLogProtectReportMetricOtherFolders.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogProtectReportMetricOtherFolders.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogProtectReportMetricOtherFolders {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case otherFolders = "other_folders"
    }
}
