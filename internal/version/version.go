package version

import (
	"fmt"
	"runtime"
)

var (
	app          string = "unknown"
	buildVersion string = "unknown"
	buildCommit  string = "unknown"
)

func GetVersionString() string {
	return fmt.Sprintf("%s on version '%s' (commit %s), %s", app, buildVersion, buildCommit, runtime.Version())
}
