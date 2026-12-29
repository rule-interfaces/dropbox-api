import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeFileAddFromAutomation: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeFileAddFromAutomation.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .fileAddFromAutomation
        }

        private init(tag: Dropbox.TeamLogEventTypeFileAddFromAutomation.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeFileAddFromAutomation.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeFileAddFromAutomation {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileAddFromAutomation = "file_add_from_automation"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeFileCopy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeFileCopy.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .fileCopy
        }

        private init(tag: Dropbox.TeamLogEventTypeFileCopy.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeFileCopy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeFileCopy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileCopy = "file_copy"
    }
}
