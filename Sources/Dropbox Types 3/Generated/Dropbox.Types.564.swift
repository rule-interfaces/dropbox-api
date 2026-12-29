import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDataPlacementRestrictionSatisfyPolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDataPlacementRestrictionSatisfyPolicy.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .dataPlacementRestrictionSatisfyPolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeDataPlacementRestrictionSatisfyPolicy.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDataPlacementRestrictionSatisfyPolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDataPlacementRestrictionSatisfyPolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dataPlacementRestrictionSatisfyPolicy = "data_placement_restriction_satisfy_policy"
    }
}
