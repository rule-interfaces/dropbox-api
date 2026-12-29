import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogProtectReportMetricSharedDrivesPersonal: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogProtectReportMetricSharedDrivesPersonal.Tag

        public init() {
            self.tag = .sharedDrivesPersonal
        }

        private init(tag: Dropbox.TeamLogProtectReportMetricSharedDrivesPersonal.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogProtectReportMetricSharedDrivesPersonal.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogProtectReportMetricSharedDrivesPersonal {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedDrivesPersonal = "shared_drives_personal"
    }
}
