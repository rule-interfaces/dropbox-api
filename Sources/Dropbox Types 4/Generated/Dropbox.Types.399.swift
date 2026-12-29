import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogProtectReportMetricExternalModifiedOver2YearsPersonal: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogProtectReportMetricExternalModifiedOver2YearsPersonal.Tag

        public init() {
            self.tag = .externalModifiedOver2YearsPersonal
        }

        private init(tag: Dropbox.TeamLogProtectReportMetricExternalModifiedOver2YearsPersonal.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogProtectReportMetricExternalModifiedOver2YearsPersonal.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogProtectReportMetricExternalModifiedOver2YearsPersonal {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case externalModifiedOver2YearsPersonal = "external_modified_over_2_years_personal"
    }
}
