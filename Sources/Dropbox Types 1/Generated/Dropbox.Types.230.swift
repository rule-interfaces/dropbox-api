import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventCategoryDash: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventCategoryDash.Tag

        public init() {
            self.tag = .dash
        }

        private init(tag: Dropbox.TeamLogEventCategoryDash.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventCategoryDash.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventCategoryDash {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dash
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventCategoryDataGovernance: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventCategoryDataGovernance.Tag

        public init() {
            self.tag = .dataGovernance
        }

        private init(tag: Dropbox.TeamLogEventCategoryDataGovernance.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventCategoryDataGovernance.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventCategoryDataGovernance {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dataGovernance = "data_governance"
    }
}
