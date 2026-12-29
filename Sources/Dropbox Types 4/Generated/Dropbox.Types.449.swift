import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogProtectReportSectionItems: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogProtectReportSectionItems.Tag

        public init() {
            self.tag = .items
        }

        private init(tag: Dropbox.TeamLogProtectReportSectionItems.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogProtectReportSectionItems.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogProtectReportSectionItems {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case items
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogProtectReportSectionOverviewOther: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogProtectReportSectionOverviewOther.Tag

        public init() {
            self.tag = .overviewOther
        }

        private init(tag: Dropbox.TeamLogProtectReportSectionOverviewOther.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogProtectReportSectionOverviewOther.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogProtectReportSectionOverviewOther {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case overviewOther = "overview_other"
    }
}
