import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeShowcaseChangeDownloadPolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeShowcaseChangeDownloadPolicy.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .showcaseChangeDownloadPolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeShowcaseChangeDownloadPolicy.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeShowcaseChangeDownloadPolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeShowcaseChangeDownloadPolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case showcaseChangeDownloadPolicy = "showcase_change_download_policy"
    }
}
