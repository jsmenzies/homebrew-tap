def portable_artifacts:
  map(select(has("zap") | not) | del(.target));

.casks[0]
| {token, version, url, sha256, artifacts, variations}
| .artifacts |= portable_artifacts
| .variations[] |= (
    {url, sha256} + if .artifacts then {artifacts: (.artifacts | portable_artifacts)} else {} end
  )
| select(.token == "fresh" and (.url | endswith("_darwin_arm64.tar.gz")))
| select(.variations.tahoe.url | endswith("_darwin_amd64.tar.gz"))
| select(.variations.arm64_linux.url | endswith("_linux_arm64.tar.gz"))
| select(.variations.x86_64_linux.url | endswith("_linux_amd64.tar.gz"))
| select(all(., .variations[]; .sha256 | test("^[0-9a-f]{64}$")))
