import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAdminAlertCategoryEnumDataLossProtection: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAdminAlertCategoryEnumDataLossProtection.Tag

        public init() {
            self.tag = .dataLossProtection
        }

        private init(tag: Dropbox.TeamLogAdminAlertCategoryEnumDataLossProtection.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAdminAlertCategoryEnumDataLossProtection.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAdminAlertCategoryEnumDataLossProtection {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dataLossProtection = "data_loss_protection"
    }
}
