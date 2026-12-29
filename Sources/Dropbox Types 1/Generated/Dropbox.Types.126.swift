import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamCommonGroupManagementTypeSystemManaged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamCommonGroupManagementTypeSystemManaged.Tag

        public init() {
            self.tag = .systemManaged
        }

        private init(tag: Dropbox.TeamCommonGroupManagementTypeSystemManaged.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamCommonGroupManagementTypeSystemManaged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamCommonGroupManagementTypeSystemManaged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case systemManaged = "system_managed"
    }
}
