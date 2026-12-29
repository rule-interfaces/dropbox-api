import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingFileMemberActionIndividualResultSuccess: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingFileMemberActionIndividualResultSuccess.Tag

        public init() {
            self.tag = .success
        }

        private init(tag: Dropbox.SharingFileMemberActionIndividualResultSuccess.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingFileMemberActionIndividualResultSuccess.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingFileMemberActionIndividualResultSuccess {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case success
    }
}
