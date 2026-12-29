import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsGroupDeleteDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsGroupDeleteDetails.Tag
        public var isCompanyManaged: Bool?

        public init(isCompanyManaged: Bool? = nil) {
            self.isCompanyManaged = isCompanyManaged
            self.tag = .groupDeleteDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsGroupDeleteDetails.Tag, isCompanyManaged: Bool?) {
            self.tag = tag
            self.isCompanyManaged = isCompanyManaged
        }
    }
}

extension Dropbox.TeamLogEventDetailsGroupDeleteDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsGroupDeleteDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupDeleteDetails = "group_delete_details"
    }
}
