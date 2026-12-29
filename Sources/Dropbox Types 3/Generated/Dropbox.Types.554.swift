import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeNoteShared: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeNoteShared.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .noteShared
        }

        private init(tag: Dropbox.TeamLogEventTypeNoteShared.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeNoteShared.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeNoteShared {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noteShared = "note_shared"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeNoteShareReceive: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeNoteShareReceive.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .noteShareReceive
        }

        private init(tag: Dropbox.TeamLogEventTypeNoteShareReceive.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeNoteShareReceive.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeNoteShareReceive {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noteShareReceive = "note_share_receive"
    }
}
