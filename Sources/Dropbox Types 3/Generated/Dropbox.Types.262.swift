import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgRetrieveFrozenFile: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgRetrieveFrozenFile.Tag

        public init() {
            self.tag = .retrieveFrozenFile
        }

        private init(tag: Dropbox.TeamLogEventTypeArgRetrieveFrozenFile.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgRetrieveFrozenFile.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgRetrieveFrozenFile {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case retrieveFrozenFile = "retrieve_frozen_file"
    }
}
