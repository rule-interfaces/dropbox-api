import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogClassificationTypePersonalInformation: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogClassificationTypePersonalInformation.Tag

        public init() {
            self.tag = .personalInformation
        }

        private init(tag: Dropbox.TeamLogClassificationTypePersonalInformation.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogClassificationTypePersonalInformation.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogClassificationTypePersonalInformation {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case personalInformation = "personal_information"
    }
}
