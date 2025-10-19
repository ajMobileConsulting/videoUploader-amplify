// swiftlint:disable all
import Amplify
import Foundation

public enum UpdatePageStatus: String, EnumPersistable {
  case publish
  case future
  case draft
  case pending
  case `private`
}