import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogProtectReportMetricSharedDrivesInternal: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogProtectReportMetricSharedDrivesInternal.Tag

        public init() {
            self.tag = .sharedDrivesInternal
        }

        private init(tag: Dropbox.TeamLogProtectReportMetricSharedDrivesInternal.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogProtectReportMetricSharedDrivesInternal.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogProtectReportMetricSharedDrivesInternal {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedDrivesInternal = "shared_drives_internal"
    }
}
