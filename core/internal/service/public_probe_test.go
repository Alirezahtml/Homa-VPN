package service

import (
	"errors"
	"testing"
)

// The probe's memo outlives no engine: a fresh start clears it, so the
// last run's failed probe never stands as the new engine's answer.
func TestPublicProbeMemoResetsOnEngineStart(t *testing.T) {
	rememberPublicProbe(errors.New("the public engine is not running"))
	if _, _, _, known := lastPublicProbe(); !known {
		t.Fatal("the memo was lost before any reset ran")
	}
	resetPublicProbe()
	if _, _, _, known := lastPublicProbe(); known {
		t.Fatal("the stale probe outlived the engine's start")
	}
	if publicProbeOK.Load() {
		t.Fatal("the probe's flag kept the old yes after the reset")
	}
}
