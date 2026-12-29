import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogProtectReportMetricOtherSharedDrives: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogProtectReportMetricOtherSharedDrives.Tag

        public init() {
            self.tag = .otherSharedDrives
        }

        private init(tag: Dropbox.TeamLogProtectReportMetricOtherSharedDrives.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogProtectReportMetricOtherSharedDrives.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogProtectReportMetricOtherSharedDrives {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case otherSharedDrives = "other_shared_drives"
    }
}
