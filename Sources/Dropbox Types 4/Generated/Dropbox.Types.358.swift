import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogLabelTypePersonalInformation: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogLabelTypePersonalInformation.Tag

        public init() {
            self.tag = .personalInformation
        }

        private init(tag: Dropbox.TeamLogLabelTypePersonalInformation.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogLabelTypePersonalInformation.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogLabelTypePersonalInformation {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case personalInformation = "personal_information"
    }
}
