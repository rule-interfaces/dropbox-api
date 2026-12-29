import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingJobStatusComplete: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingJobStatusComplete.Tag

        public init() {
            self.tag = .complete
        }

        private init(tag: Dropbox.SharingJobStatusComplete.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingJobStatusComplete.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingJobStatusComplete {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case complete
    }
}
