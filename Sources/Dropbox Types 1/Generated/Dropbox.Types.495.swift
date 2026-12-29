import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAdminAlertCategoryEnumInformationGovernance: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAdminAlertCategoryEnumInformationGovernance.Tag

        public init() {
            self.tag = .informationGovernance
        }

        private init(tag: Dropbox.TeamLogAdminAlertCategoryEnumInformationGovernance.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAdminAlertCategoryEnumInformationGovernance.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAdminAlertCategoryEnumInformationGovernance {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case informationGovernance = "information_governance"
    }
}
