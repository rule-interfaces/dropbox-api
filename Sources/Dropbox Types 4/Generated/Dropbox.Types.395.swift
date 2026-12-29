import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogProtectReportMetricExternalModifiedOver1YearPublic: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogProtectReportMetricExternalModifiedOver1YearPublic.Tag

        public init() {
            self.tag = .externalModifiedOver1YearPublic
        }

        private init(tag: Dropbox.TeamLogProtectReportMetricExternalModifiedOver1YearPublic.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogProtectReportMetricExternalModifiedOver1YearPublic.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogProtectReportMetricExternalModifiedOver1YearPublic {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case externalModifiedOver1YearPublic = "external_modified_over_1_year_public"
    }
}
