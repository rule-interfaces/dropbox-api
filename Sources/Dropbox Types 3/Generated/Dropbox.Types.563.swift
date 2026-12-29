import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDataPlacementRestrictionChangePolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDataPlacementRestrictionChangePolicy.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .dataPlacementRestrictionChangePolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeDataPlacementRestrictionChangePolicy.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDataPlacementRestrictionChangePolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDataPlacementRestrictionChangePolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dataPlacementRestrictionChangePolicy = "data_placement_restriction_change_policy"
    }
}
