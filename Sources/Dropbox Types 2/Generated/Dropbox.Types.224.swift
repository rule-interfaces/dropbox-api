import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDataPlacementRestrictionChangePolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDataPlacementRestrictionChangePolicy.Tag

        public init() {
            self.tag = .dataPlacementRestrictionChangePolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDataPlacementRestrictionChangePolicy.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDataPlacementRestrictionChangePolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDataPlacementRestrictionChangePolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dataPlacementRestrictionChangePolicy = "data_placement_restriction_change_policy"
    }
}
