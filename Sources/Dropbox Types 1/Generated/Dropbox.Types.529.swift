import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAiThirdPartySharingDropboxBasePolicyDefault: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAiThirdPartySharingDropboxBasePolicyDefault.Tag

        public init() {
            self.tag = .`default`
        }

        private init(tag: Dropbox.TeamLogAiThirdPartySharingDropboxBasePolicyDefault.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAiThirdPartySharingDropboxBasePolicyDefault.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAiThirdPartySharingDropboxBasePolicyDefault {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `default`
    }
}
