import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeGroupDelete: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeGroupDelete.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .groupDelete
        }

        private init(tag: Dropbox.TeamLogEventTypeGroupDelete.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeGroupDelete.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeGroupDelete {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupDelete = "group_delete"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeGroupDescriptionUpdated: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeGroupDescriptionUpdated.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .groupDescriptionUpdated
        }

        private init(tag: Dropbox.TeamLogEventTypeGroupDescriptionUpdated.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeGroupDescriptionUpdated.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeGroupDescriptionUpdated {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupDescriptionUpdated = "group_description_updated"
    }
}
