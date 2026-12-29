import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamCommonGroupManagementTypeCompanyManaged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamCommonGroupManagementTypeCompanyManaged.Tag

        public init() {
            self.tag = .companyManaged
        }

        private init(tag: Dropbox.TeamCommonGroupManagementTypeCompanyManaged.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamCommonGroupManagementTypeCompanyManaged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamCommonGroupManagementTypeCompanyManaged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case companyManaged = "company_managed"
    }
}
