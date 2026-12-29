import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogPlacementRestrictionCanadaOnly: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogPlacementRestrictionCanadaOnly.Tag

        public init() {
            self.tag = .canadaOnly
        }

        private init(tag: Dropbox.TeamLogPlacementRestrictionCanadaOnly.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogPlacementRestrictionCanadaOnly.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogPlacementRestrictionCanadaOnly {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case canadaOnly = "canada_only"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogPlacementRestrictionEuropeOnly: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogPlacementRestrictionEuropeOnly.Tag

        public init() {
            self.tag = .europeOnly
        }

        private init(tag: Dropbox.TeamLogPlacementRestrictionEuropeOnly.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogPlacementRestrictionEuropeOnly.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogPlacementRestrictionEuropeOnly {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case europeOnly = "europe_only"
    }
}
