import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogPlacementRestrictionUkOnly: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogPlacementRestrictionUkOnly.Tag

        public init() {
            self.tag = .ukOnly
        }

        private init(tag: Dropbox.TeamLogPlacementRestrictionUkOnly.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogPlacementRestrictionUkOnly.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogPlacementRestrictionUkOnly {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ukOnly = "uk_only"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogPlacementRestrictionUsS3Only: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogPlacementRestrictionUsS3Only.Tag

        public init() {
            self.tag = .usS3Only
        }

        private init(tag: Dropbox.TeamLogPlacementRestrictionUsS3Only.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogPlacementRestrictionUsS3Only.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogPlacementRestrictionUsS3Only {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case usS3Only = "us_s3_only"
    }
}
