import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamFeatureHasDistinctMemberHomes: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamFeatureHasDistinctMemberHomes.Tag

        public init() {
            self.tag = .hasDistinctMemberHomes
        }

        private init(tag: Dropbox.TeamFeatureHasDistinctMemberHomes.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamFeatureHasDistinctMemberHomes.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamFeatureHasDistinctMemberHomes {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hasDistinctMemberHomes = "has_distinct_member_homes"
    }
}
