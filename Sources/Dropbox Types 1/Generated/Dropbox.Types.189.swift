import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperFolderSharingPolicyTypeTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.PaperFolderSharingPolicyTypeTeam.Tag

        public init() {
            self.tag = .team
        }

        private init(tag: Dropbox.PaperFolderSharingPolicyTypeTeam.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.PaperFolderSharingPolicyTypeTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.PaperFolderSharingPolicyTypeTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case team
    }
}
