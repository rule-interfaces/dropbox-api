import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogPlacementRestrictionJapanOnly: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogPlacementRestrictionJapanOnly.Tag

        public init() {
            self.tag = .japanOnly
        }

        private init(tag: Dropbox.TeamLogPlacementRestrictionJapanOnly.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogPlacementRestrictionJapanOnly.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogPlacementRestrictionJapanOnly {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case japanOnly = "japan_only"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogPlacementRestrictionNone: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogPlacementRestrictionNone.Tag

        public init() {
            self.tag = .none
        }

        private init(tag: Dropbox.TeamLogPlacementRestrictionNone.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogPlacementRestrictionNone.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogPlacementRestrictionNone {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case none
    }
}
