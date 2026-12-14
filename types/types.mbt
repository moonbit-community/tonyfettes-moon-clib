///|
fn[T : Debug] output_debug(value : T, logger : &Logger) -> Unit {
  logger.write_string(@debug.to_string(value))
}

///|
/// Build step conditions based on OS and architecture
#derive(Debug, Eq)
pub(all) struct Condition {
  os : String?
  arch : String?
}

///|
pub impl Show for Condition with fn output(self, logger) -> Unit {
  output_debug(self, logger)
}

///|
pub impl ToJson for Condition with fn to_json(self) -> Json {
  let obj : Map[String, Json] = Map([])
  match self.os {
    Some(v) => obj["os"] = ToJson::to_json(v)
    None => ()
  }
  match self.arch {
    Some(v) => obj["arch"] = ToJson::to_json(v)
    None => ()
  }
  Json::object(obj)
}

///|
pub impl @json.FromJson for Condition with fn from_json(json, path) -> Condition raise @json.JsonDecodeError {
  guard json is Object(obj) else {
    raise @json.JsonDecodeError((path, "expected object for Condition"))
  }
  let os : String? = match obj.get("os") {
    Some(v) => Some(@json.FromJson::from_json(v, path))
    None => None
  }
  let arch : String? = match obj.get("arch") {
    Some(v) => Some(@json.FromJson::from_json(v, path))
    None => None
  }
  { os, arch, }
}

///|
/// A build step with command, optional condition, environment, and working directory
#derive(Debug, Eq)
pub(all) struct BuildStep {
  run : Array[String]
  when : Condition?
  env : Map[String, String]?
  cwd : String?
}

///|
pub impl Show for BuildStep with fn output(self, logger) -> Unit {
  output_debug(self, logger)
}

///|
pub impl ToJson for BuildStep with fn to_json(self) -> Json {
  let obj : Map[String, Json] = Map([])
  obj["run"] = ToJson::to_json(self.run)
  match self.when {
    Some(v) => obj["when"] = ToJson::to_json(v)
    None => ()
  }
  match self.env {
    Some(v) => obj["env"] = ToJson::to_json(v)
    None => ()
  }
  match self.cwd {
    Some(v) => obj["cwd"] = ToJson::to_json(v)
    None => ()
  }
  Json::object(obj)
}

///|
pub impl @json.FromJson for BuildStep with fn from_json(json, path) -> BuildStep raise @json.JsonDecodeError {
  guard json is Object(obj) else {
    raise @json.JsonDecodeError((path, "expected object for BuildStep"))
  }
  let run : Array[String] = match obj.get("run") {
    Some(v) => @json.FromJson::from_json(v, path)
    None => raise @json.JsonDecodeError((path, "missing field: run"))
  }
  let when : Condition? = match obj.get("when") {
    Some(v) => Some(@json.FromJson::from_json(v, path))
    None => None
  }
  let env : Map[String, String]? = match obj.get("env") {
    Some(v) => Some(@json.FromJson::from_json(v, path))
    None => None
  }
  let cwd : String? = match obj.get("cwd") {
    Some(v) => Some(@json.FromJson::from_json(v, path))
    None => None
  }
  { run, when, env, cwd, }
}

///|
/// Tarball source - download and extract archive
#derive(Debug, Eq)
pub(all) struct TarballSource {
  url : String
  sha256 : String?
  strip_components : Int32?
  dest : String?
}

///|
pub impl Show for TarballSource with fn output(self, logger) -> Unit {
  output_debug(self, logger)
}

///|
pub impl ToJson for TarballSource with fn to_json(self) -> Json {
  let obj : Map[String, Json] = Map([])
  obj["url"] = ToJson::to_json(self.url)
  match self.sha256 {
    Some(v) => obj["sha256"] = ToJson::to_json(v)
    None => ()
  }
  match self.strip_components {
    Some(v) => obj["strip_components"] = ToJson::to_json(v)
    None => ()
  }
  match self.dest {
    Some(v) => obj["dest"] = ToJson::to_json(v)
    None => ()
  }
  Json::object(obj)
}

///|
pub impl @json.FromJson for TarballSource with fn from_json(json, path) -> TarballSource raise @json.JsonDecodeError {
  guard json is Object(obj) else {
    raise @json.JsonDecodeError((path, "expected object for TarballSource"))
  }
  let url : String = match obj.get("url") {
    Some(v) => @json.FromJson::from_json(v, path)
    None => raise @json.JsonDecodeError((path, "missing field: url"))
  }
  let sha256 : String? = match obj.get("sha256") {
    Some(v) => Some(@json.FromJson::from_json(v, path))
    None => None
  }
  let strip_components : Int32? = match obj.get("strip_components") {
    Some(v) => Some(@json.FromJson::from_json(v, path))
    None => None
  }
  let dest : String? = match obj.get("dest") {
    Some(v) => Some(@json.FromJson::from_json(v, path))
    None => None
  }
  { url, sha256, strip_components, dest, }
}

///|
/// Git source - clone repository
#derive(Debug, Eq)
pub(all) struct GitSource {
  url : String
  ref_ : String
  shallow : Bool?
  dest : String?
}

///|
pub impl Show for GitSource with fn output(self, logger) -> Unit {
  output_debug(self, logger)
}

///|
pub impl ToJson for GitSource with fn to_json(self) -> Json {
  let obj : Map[String, Json] = Map([])
  obj["url"] = ToJson::to_json(self.url)
  obj["ref"] = ToJson::to_json(self.ref_)
  match self.shallow {
    Some(v) => obj["shallow"] = ToJson::to_json(v)
    None => ()
  }
  match self.dest {
    Some(v) => obj["dest"] = ToJson::to_json(v)
    None => ()
  }
  Json::object(obj)
}

///|
pub impl @json.FromJson for GitSource with fn from_json(json, path) -> GitSource raise @json.JsonDecodeError {
  guard json is Object(obj) else {
    raise @json.JsonDecodeError((path, "expected object for GitSource"))
  }
  let url : String = match obj.get("url") {
    Some(v) => @json.FromJson::from_json(v, path)
    None => raise @json.JsonDecodeError((path, "missing field: url"))
  }
  let ref_ : String = match obj.get("ref") {
    Some(v) => @json.FromJson::from_json(v, path)
    None => raise @json.JsonDecodeError((path, "missing field: ref"))
  }
  let shallow : Bool? = match obj.get("shallow") {
    Some(v) => Some(@json.FromJson::from_json(v, path))
    None => None
  }
  let dest : String? = match obj.get("dest") {
    Some(v) => Some(@json.FromJson::from_json(v, path))
    None => None
  }
  { url, ref_, shallow, dest, }
}

///|
/// File source - download single file or copy from package dir
#derive(Debug, Eq)
pub(all) struct FileSource {
  url : String?
  path : String?
  sha256 : String?
  dest : String?
}

///|
pub impl Show for FileSource with fn output(self, logger) -> Unit {
  output_debug(self, logger)
}

///|
pub impl ToJson for FileSource with fn to_json(self) -> Json {
  let obj : Map[String, Json] = Map([])
  match self.url {
    Some(v) => obj["url"] = ToJson::to_json(v)
    None => ()
  }
  match self.path {
    Some(v) => obj["path"] = ToJson::to_json(v)
    None => ()
  }
  match self.sha256 {
    Some(v) => obj["sha256"] = ToJson::to_json(v)
    None => ()
  }
  match self.dest {
    Some(v) => obj["dest"] = ToJson::to_json(v)
    None => ()
  }
  Json::object(obj)
}

///|
pub impl @json.FromJson for FileSource with fn from_json(json, path) -> FileSource raise @json.JsonDecodeError {
  guard json is Object(obj) else {
    raise @json.JsonDecodeError((path, "expected object for FileSource"))
  }
  let url : String? = match obj.get("url") {
    Some(v) => Some(@json.FromJson::from_json(v, path))
    None => None
  }
  let file_path : String? = match obj.get("path") {
    Some(v) => Some(@json.FromJson::from_json(v, path))
    None => None
  }
  let sha256 : String? = match obj.get("sha256") {
    Some(v) => Some(@json.FromJson::from_json(v, path))
    None => None
  }
  let dest : String? = match obj.get("dest") {
    Some(v) => Some(@json.FromJson::from_json(v, path))
    None => None
  }
  { url, path: file_path, sha256, dest, }
}

///|
/// Local source - reference local directory
#derive(Debug, Eq)
pub(all) struct LocalSource {
  path : String
  dest : String?
}

///|
pub impl Show for LocalSource with fn output(self, logger) -> Unit {
  output_debug(self, logger)
}

///|
pub impl ToJson for LocalSource with fn to_json(self) -> Json {
  let obj : Map[String, Json] = Map([])
  obj["path"] = ToJson::to_json(self.path)
  match self.dest {
    Some(v) => obj["dest"] = ToJson::to_json(v)
    None => ()
  }
  Json::object(obj)
}

///|
pub impl @json.FromJson for LocalSource with fn from_json(json, path) -> LocalSource raise @json.JsonDecodeError {
  guard json is Object(obj) else {
    raise @json.JsonDecodeError((path, "expected object for LocalSource"))
  }
  let local_path : String = match obj.get("path") {
    Some(v) => @json.FromJson::from_json(v, path)
    None => raise @json.JsonDecodeError((path, "missing field: path"))
  }
  let dest : String? = match obj.get("dest") {
    Some(v) => Some(@json.FromJson::from_json(v, path))
    None => None
  }
  { path: local_path, dest, }
}

///|
/// Source specification - discriminated by "type" field in JSON
#derive(Debug, Eq)
pub(all) enum Source {
  Tarball(TarballSource)
  Git(GitSource)
  File(FileSource)
  Local(LocalSource)
}

///|
pub impl Show for Source with fn output(self, logger) -> Unit {
  output_debug(self, logger)
}

///|
pub impl ToJson for Source with fn to_json(self) -> Json {
  match self {
    Tarball(src) => {
      guard ToJson::to_json(src) is Object(obj) else {
        abort("TarballSource.to_json should return Object")
      }
      obj["type"] = Json::string("tarball")
      Json::object(obj)
    }
    Git(src) => {
      guard ToJson::to_json(src) is Object(obj) else {
        abort("GitSource.to_json should return Object")
      }
      obj["type"] = Json::string("git")
      Json::object(obj)
    }
    File(src) => {
      guard ToJson::to_json(src) is Object(obj) else {
        abort("FileSource.to_json should return Object")
      }
      obj["type"] = Json::string("file")
      Json::object(obj)
    }
    Local(src) => {
      guard ToJson::to_json(src) is Object(obj) else {
        abort("LocalSource.to_json should return Object")
      }
      obj["type"] = Json::string("local")
      Json::object(obj)
    }
  }
}

///|
pub impl @json.FromJson for Source with fn from_json(json, path) -> Source raise @json.JsonDecodeError {
  guard json is Object(obj) else {
    raise @json.JsonDecodeError((path, "expected object for Source"))
  }
  let type_field = match obj.get("type") {
    Some(String(t)) => t
    Some(_) =>
      raise @json.JsonDecodeError((path, "type field must be a string"))
    None => raise @json.JsonDecodeError((path, "missing type field in Source"))
  }
  match type_field {
    "tarball" => Tarball(@json.FromJson::from_json(json, path))
    "git" => Git(@json.FromJson::from_json(json, path))
    "file" => {
      let src : FileSource = @json.FromJson::from_json(json, path)
      // Validate XOR constraint: must have url OR path, not both, not neither
      match (src.url, src.path) {
        (None, None) =>
          raise @json.JsonDecodeError(
            (path, "FileSource must have either url or path"),
          )
        (Some(_), Some(_)) =>
          raise @json.JsonDecodeError(
            (path, "FileSource cannot have both url and path"),
          )
        _ => File(src)
      }
    }
    "local" => Local(@json.FromJson::from_json(json, path))
    _ =>
      raise @json.JsonDecodeError((path, "unknown source type: \{type_field}"))
  }
}

///|
/// Package manifest.json in the repository
#derive(Debug, Eq)
pub(all) struct PackageManifest {
  description : String?
  author : String?
  license : String?
  homepage : String?
  source : Array[Source]
  dependencies : Map[String, String]?
  build : Array[BuildStep]
}

///|
pub impl Show for PackageManifest with fn output(self, logger) -> Unit {
  output_debug(self, logger)
}

///|
pub impl ToJson for PackageManifest with fn to_json(self) -> Json {
  let obj : Map[String, Json] = Map([])
  match self.description {
    Some(v) => obj["description"] = ToJson::to_json(v)
    None => ()
  }
  match self.author {
    Some(v) => obj["author"] = ToJson::to_json(v)
    None => ()
  }
  match self.license {
    Some(v) => obj["license"] = ToJson::to_json(v)
    None => ()
  }
  match self.homepage {
    Some(v) => obj["homepage"] = ToJson::to_json(v)
    None => ()
  }
  obj["source"] = ToJson::to_json(self.source)
  match self.dependencies {
    Some(v) => obj["dependencies"] = ToJson::to_json(v)
    None => ()
  }
  obj["build"] = ToJson::to_json(self.build)
  Json::object(obj)
}

///|
pub impl @json.FromJson for PackageManifest with fn from_json(json, path) -> PackageManifest raise @json.JsonDecodeError {
  guard json is Object(obj) else {
    raise @json.JsonDecodeError((path, "expected object for PackageManifest"))
  }
  let description : String? = match obj.get("description") {
    Some(v) => Some(@json.FromJson::from_json(v, path))
    None => None
  }
  let author : String? = match obj.get("author") {
    Some(v) => Some(@json.FromJson::from_json(v, path))
    None => None
  }
  let license : String? = match obj.get("license") {
    Some(v) => Some(@json.FromJson::from_json(v, path))
    None => None
  }
  let homepage : String? = match obj.get("homepage") {
    Some(v) => Some(@json.FromJson::from_json(v, path))
    None => None
  }
  let source : Array[Source] = match obj.get("source") {
    Some(v) => @json.FromJson::from_json(v, path)
    None => raise @json.JsonDecodeError((path, "missing field: source"))
  }
  let dependencies : Map[String, String]? = match obj.get("dependencies") {
    Some(v) => Some(@json.FromJson::from_json(v, path))
    None => None
  }
  let build : Array[BuildStep] = match obj.get("build") {
    Some(v) => @json.FromJson::from_json(v, path)
    None => raise @json.JsonDecodeError((path, "missing field: build"))
  }
  { description, author, license, homepage, source, dependencies, build, }
}

///|
/// Project dependencies from moon.lib.json
#derive(Debug, Eq)
pub(all) struct ProjectDependencies {
  dependencies : Map[String, String]
}

///|
pub impl Show for ProjectDependencies with fn output(self, logger) -> Unit {
  output_debug(self, logger)
}

///|
pub impl ToJson for ProjectDependencies with fn to_json(self) -> Json {
  let obj : Map[String, Json] = Map([])
  obj["dependencies"] = ToJson::to_json(self.dependencies)
  Json::object(obj)
}

///|
pub impl @json.FromJson for ProjectDependencies with fn from_json(json, path) -> ProjectDependencies raise @json.JsonDecodeError {
  guard json is Object(obj) else {
    raise @json.JsonDecodeError(
      (path, "expected object for ProjectDependencies"),
    )
  }
  let dependencies : Map[String, String] = match obj.get("dependencies") {
    Some(v) => @json.FromJson::from_json(v, path)
    None => raise @json.JsonDecodeError((path, "missing field: dependencies"))
  }
  { dependencies, }
}

///|
/// Repository configuration
#derive(Debug, Eq)
pub(all) struct Config {
  repositories : Array[String]
}

///|
pub impl Show for Config with fn output(self, logger) -> Unit {
  output_debug(self, logger)
}

///|
pub impl ToJson for Config with fn to_json(self) -> Json {
  let obj : Map[String, Json] = Map([])
  obj["repositories"] = ToJson::to_json(self.repositories)
  Json::object(obj)
}

///|
pub impl @json.FromJson for Config with fn from_json(json, path) -> Config raise @json.JsonDecodeError {
  guard json is Object(obj) else {
    raise @json.JsonDecodeError((path, "expected object for Config"))
  }
  let repositories : Array[String] = match obj.get("repositories") {
    Some(v) => @json.FromJson::from_json(v, path)
    None => raise @json.JsonDecodeError((path, "missing field: repositories"))
  }
  { repositories, }
}

///|
/// Information about an installed library
#derive(Debug, Eq)
pub(all) struct InstalledLibrary {
  version : String
  installed_at : String
  files : Array[String]
}

///|
pub impl Show for InstalledLibrary with fn output(self, logger) -> Unit {
  output_debug(self, logger)
}

///|
pub impl ToJson for InstalledLibrary with fn to_json(self) -> Json {
  let obj : Map[String, Json] = Map([])
  obj["version"] = ToJson::to_json(self.version)
  obj["installed_at"] = ToJson::to_json(self.installed_at)
  obj["files"] = ToJson::to_json(self.files)
  Json::object(obj)
}

///|
pub impl @json.FromJson for InstalledLibrary with fn from_json(json, path) -> InstalledLibrary raise @json.JsonDecodeError {
  guard json is Object(obj) else {
    raise @json.JsonDecodeError((path, "expected object for InstalledLibrary"))
  }
  let version : String = match obj.get("version") {
    Some(v) => @json.FromJson::from_json(v, path)
    None => raise @json.JsonDecodeError((path, "missing field: version"))
  }
  let installed_at : String = match obj.get("installed_at") {
    Some(v) => @json.FromJson::from_json(v, path)
    None => raise @json.JsonDecodeError((path, "missing field: installed_at"))
  }
  let files : Array[String] = match obj.get("files") {
    Some(v) => @json.FromJson::from_json(v, path)
    None => raise @json.JsonDecodeError((path, "missing field: files"))
  }
  { version, installed_at, files, }
}

///|
/// Install manifest tracking installed libraries
#derive(Debug, Eq)
pub(all) struct InstallManifest {
  installed : Map[String, InstalledLibrary]
}

///|
pub impl Show for InstallManifest with fn output(self, logger) -> Unit {
  output_debug(self, logger)
}

///|
pub impl ToJson for InstallManifest with fn to_json(self) -> Json {
  let obj : Map[String, Json] = Map([])
  obj["installed"] = ToJson::to_json(self.installed)
  Json::object(obj)
}

///|
pub impl @json.FromJson for InstallManifest with fn from_json(json, path) -> InstallManifest raise @json.JsonDecodeError {
  guard json is Object(obj) else {
    raise @json.JsonDecodeError((path, "expected object for InstallManifest"))
  }
  let installed : Map[String, InstalledLibrary] = match obj.get("installed") {
    Some(v) => @json.FromJson::from_json(v, path)
    None => raise @json.JsonDecodeError((path, "missing field: installed"))
  }
  { installed, }
}
