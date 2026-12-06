# License keys for the tests

Signed by the portal's own signer (`hivepaas-portal`, `pkg/licensesig`) with its
development keys (`config/devkeys`), whose private halves are public: no release
trusts them. Made 2026-12-05 at portal commit 6d75d4b.

- `plus.key`, and `plus-renewed.key`, a newer key of the same license.
- `plus-2099.key`, and `plus-2099-renewed.key`, a newer key of it: Plus to
  2099, for the app's UI tests, which run on any day.
- `trial.key`: Plus, a trial, no grace; `trial-ended.key`, one that ended in
  January 2026.
- `business.key`: Business, 25 seats.
- `unknown-plan.key`: shellwing's context, a plan of another product's (`pro`).
- `other-product.key`: packwing's context.

To make them again, put this program in a module of its own, with
`replace github.com/hivepaas/hivepaas-portal => <the portal>`, and run it with
the portal's directory and this one:

```go
package main

import (
	"fmt"
	"os"
	"path/filepath"
	"time"

	"github.com/hivepaas/hivepaas-portal/pkg/licensesig"
)

func must[T any](v T, err error) T {
	if err != nil {
		panic(err)
	}
	return v
}

func main() {
	portal, out := os.Args[1], os.Args[2]
	keys := []string{filepath.Join(portal, "config/devkeys/dev-ed.key"), filepath.Join(portal, "config/devkeys/dev-ml.key")}
	plans := []string{"shellwing-plus", "shellwing-pro", "shellwing-business"}
	sw := must(licensesig.LoadSignerFor(licensesig.Profile{Context: "shellwing-license-v1", Plans: plans,
		Limits: []string{"seats"}, ForAccount: true}, keys))
	odd := must(licensesig.LoadSignerFor(licensesig.Profile{Context: "shellwing-license-v1",
		Plans: append(plans, "pro"), Limits: []string{"seats"}, ForAccount: true}, keys))
	pw := must(licensesig.LoadSignerFor(licensesig.Profile{Context: "packwing-license-v1",
		Plans: []string{"pro", "enterprise"}, Limits: []string{"seats"}, ForAccount: true}, keys))
	at := func(s string) time.Time { return must(time.Parse(time.RFC3339, s)) }
	p := func(id, plan, issued, expires string, grace int, trial bool, limits map[string]int) *licensesig.Payload {
		return &licensesig.Payload{Version: 1, LicenseID: id, Customer: licensesig.Customer{ID: "acc_example",
			Name: "Example Co.", Email: "billing@example.com"}, Plan: plan, Limits: limits, Installations: []string{},
			IssuedAt: at(issued), ExpiresAt: at(expires), GraceDays: grace, Trial: trial}
	}
	write := func(name string, s *licensesig.Signer, pl *licensesig.Payload) {
		must(0, os.WriteFile(filepath.Join(out, name), []byte(must(s.Sign(pl))+"\n"), 0o644))
		fmt.Println(name)
	}
	write("plus.key", sw, p("lic-plus", "shellwing-plus", "2026-12-01T00:00:00Z", "2027-01-01T00:00:00Z", 30, false, nil))
	write("plus-renewed.key", sw, p("lic-plus", "shellwing-plus", "2027-01-01T00:00:00Z", "2027-02-01T00:00:00Z", 30, false, nil))
	write("plus-2099.key", sw, p("lic-plus-ui", "shellwing-plus", "2026-12-01T00:00:00Z", "2099-01-01T00:00:00Z", 30, false, nil))
	write("plus-2099-renewed.key", sw, p("lic-plus-ui", "shellwing-plus", "2026-12-02T00:00:00Z", "2099-02-01T00:00:00Z", 30, false, nil))
	write("trial.key", sw, p("lic-trial", "shellwing-plus", "2026-12-01T00:00:00Z", "2026-12-15T00:00:00Z", 0, true, nil))
	write("trial-ended.key", sw, p("lic-trial-ended", "shellwing-plus", "2026-01-01T00:00:00Z", "2026-01-15T00:00:00Z", 0, true, nil))
	write("business.key", sw, p("lic-business", "shellwing-business", "2026-12-01T00:00:00Z", "2027-12-01T00:00:00Z", 30, false, map[string]int{"seats": 25}))
	write("unknown-plan.key", odd, p("lic-odd", "pro", "2026-12-01T00:00:00Z", "2027-01-01T00:00:00Z", 30, false, nil))
	write("other-product.key", pw, p("lic-pw", "pro", "2026-12-01T00:00:00Z", "2027-12-01T00:00:00Z", 0, false, nil))
}
```
