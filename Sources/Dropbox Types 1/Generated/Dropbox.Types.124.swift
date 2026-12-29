import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamCommonGroupManagementTypeUserManaged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamCommonGroupManagementTypeUserManaged.Tag

        public init() {
            self.tag = .userManaged
        }

        private init(tag: Dropbox.TeamCommonGroupManagementTypeUserManaged.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamCommonGroupManagementTypeUserManaged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamCommonGroupManagementTypeUserManaged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userManaged = "user_managed"
    }
}
