import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingRemoveMemberJobStatusInProgress: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingRemoveMemberJobStatusInProgress.Tag

        public init() {
            self.tag = .inProgress
        }

        private init(tag: Dropbox.SharingRemoveMemberJobStatusInProgress.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingRemoveMemberJobStatusInProgress.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingRemoveMemberJobStatusInProgress {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inProgress = "in_progress"
    }
}
