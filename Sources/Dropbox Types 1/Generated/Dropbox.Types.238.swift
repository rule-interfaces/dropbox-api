import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventCategoryReports: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventCategoryReports.Tag

        public init() {
            self.tag = .reports
        }

        private init(tag: Dropbox.TeamLogEventCategoryReports.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventCategoryReports.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventCategoryReports {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case reports
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventCategorySharing: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventCategorySharing.Tag

        public init() {
            self.tag = .sharing
        }

        private init(tag: Dropbox.TeamLogEventCategorySharing.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventCategorySharing.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventCategorySharing {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharing
    }
}
