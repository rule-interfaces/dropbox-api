import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSfAddGroup: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSfAddGroup.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sfAddGroup
        }

        private init(tag: Dropbox.TeamLogEventTypeSfAddGroup.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSfAddGroup.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSfAddGroup {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sfAddGroup = "sf_add_group"
    }
}
