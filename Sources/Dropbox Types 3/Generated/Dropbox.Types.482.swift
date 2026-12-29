import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeMediaHubFileDownloaded: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeMediaHubFileDownloaded.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .mediaHubFileDownloaded
        }

        private init(tag: Dropbox.TeamLogEventTypeMediaHubFileDownloaded.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeMediaHubFileDownloaded.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeMediaHubFileDownloaded {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mediaHubFileDownloaded = "media_hub_file_downloaded"
    }
}
