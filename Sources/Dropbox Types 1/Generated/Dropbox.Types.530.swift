import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAiThirdPartySharingDropboxBasePolicyDisabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAiThirdPartySharingDropboxBasePolicyDisabled.Tag

        public init() {
            self.tag = .disabled
        }

        private init(tag: Dropbox.TeamLogAiThirdPartySharingDropboxBasePolicyDisabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAiThirdPartySharingDropboxBasePolicyDisabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAiThirdPartySharingDropboxBasePolicyDisabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case disabled
    }
}
