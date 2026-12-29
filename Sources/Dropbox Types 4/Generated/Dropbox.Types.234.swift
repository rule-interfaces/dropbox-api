import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeRetrieveFrozenFile: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeRetrieveFrozenFile.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .retrieveFrozenFile
        }

        private init(tag: Dropbox.TeamLogEventTypeRetrieveFrozenFile.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeRetrieveFrozenFile.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeRetrieveFrozenFile {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case retrieveFrozenFile = "retrieve_frozen_file"
    }
}
