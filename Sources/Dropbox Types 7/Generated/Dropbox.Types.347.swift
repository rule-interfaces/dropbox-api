public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamReportsTeamReportFailureReason: Hashable, Sendable, JSON.Coded {
        indirect case temporaryError(Dropbox.TeamReportsTeamReportFailureReasonTemporaryError)
        indirect case manyReportsAtOnce(Dropbox.TeamReportsTeamReportFailureReasonManyReportsAtOnce)
        indirect case tooMuchData(Dropbox.TeamReportsTeamReportFailureReasonTooMuchData)
        case other(JSON)
    }
}

extension Dropbox.TeamReportsTeamReportFailureReason {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("temporary_error") { return .temporaryError(try Dropbox.TeamReportsTeamReportFailureReasonTemporaryError.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("many_reports_at_once") {
                    return .manyReportsAtOnce(try Dropbox.TeamReportsTeamReportFailureReasonManyReportsAtOnce.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("too_much_data") { return .tooMuchData(try Dropbox.TeamReportsTeamReportFailureReasonTooMuchData.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .temporaryError(let value): try Dropbox.TeamReportsTeamReportFailureReasonTemporaryError.coder.json(value)
                case .manyReportsAtOnce(let value): try Dropbox.TeamReportsTeamReportFailureReasonManyReportsAtOnce.coder.json(value)
                case .tooMuchData(let value): try Dropbox.TeamReportsTeamReportFailureReasonTooMuchData.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
