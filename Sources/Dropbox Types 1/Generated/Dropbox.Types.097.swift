import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingMemberActionMakeViewer: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingMemberActionMakeViewer.Tag

        public init() {
            self.tag = .makeViewer
        }

        private init(tag: Dropbox.SharingMemberActionMakeViewer.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingMemberActionMakeViewer.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingMemberActionMakeViewer {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case makeViewer = "make_viewer"
    }
}
