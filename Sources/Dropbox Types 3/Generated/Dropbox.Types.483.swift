import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeObjectLabelAdded: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeObjectLabelAdded.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .objectLabelAdded
        }

        private init(tag: Dropbox.TeamLogEventTypeObjectLabelAdded.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeObjectLabelAdded.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeObjectLabelAdded {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case objectLabelAdded = "object_label_added"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeObjectLabelRemoved: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeObjectLabelRemoved.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .objectLabelRemoved
        }

        private init(tag: Dropbox.TeamLogEventTypeObjectLabelRemoved.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeObjectLabelRemoved.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeObjectLabelRemoved {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case objectLabelRemoved = "object_label_removed"
    }
}
