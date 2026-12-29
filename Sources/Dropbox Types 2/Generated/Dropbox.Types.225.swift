import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDataPlacementRestrictionSatisfyPolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDataPlacementRestrictionSatisfyPolicy.Tag

        public init() {
            self.tag = .dataPlacementRestrictionSatisfyPolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDataPlacementRestrictionSatisfyPolicy.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDataPlacementRestrictionSatisfyPolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDataPlacementRestrictionSatisfyPolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dataPlacementRestrictionSatisfyPolicy = "data_placement_restriction_satisfy_policy"
    }
}
