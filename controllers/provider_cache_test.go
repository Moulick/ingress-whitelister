/*
Copyright 2021.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
*/

package controllers

import (
	"errors"
	"slices"
	"sync"
	"sync/atomic"
	"testing"
	"testing/synctest"
	"time"
)

func TestProviderCacheRefresh(t *testing.T) {
	synctest.Test(t, func(t *testing.T) {
		var cache providerCache
		first := []string{"192.0.2.0/24"}
		updated := []string{"198.51.100.0/24"}
		failure := errors.New("provider unavailable")
		calls := 0
		fetch := func() ([]string, error) {
			calls++
			switch calls {
			case 1:
				return first, nil
			case 2:
				return nil, failure
			default:
				return updated, nil
			}
		}
		check := func(want []string, wantErr error, wantCalls int) {
			t.Helper()
			got, err := cache.get("v1", "source", time.Minute, fetch)
			if !slices.Equal(got, want) || err != wantErr || calls != wantCalls {
				t.Fatalf("got %v, %v after %d fetches, want %v, %v after %d", got, err, calls, want, wantErr, wantCalls)
			}
		}

		check(first, nil, 1)
		time.Sleep(time.Minute - time.Nanosecond)
		check(first, nil, 1)
		time.Sleep(time.Nanosecond)
		check(nil, failure, 2)
		check(updated, nil, 3)
		check(updated, nil, 3)
	})
}

func TestProviderCacheScope(t *testing.T) {
	var cache providerCache
	check := func(version, name string, ttl time.Duration, wantFetch bool) {
		t.Helper()
		fetched := false
		_, err := cache.get(version, name, ttl, func() ([]string, error) {
			fetched = true
			return []string{"192.0.2.0/24"}, nil
		})
		if err != nil || fetched != wantFetch {
			t.Fatalf("provider %s at %s with TTL %s: fetched %t, want %t, error %v", name, version, ttl, fetched, wantFetch, err)
		}
	}
	check("v1", "one", time.Minute, true)
	check("v1", "two", time.Minute, true)
	check("v1", "one", time.Minute, false)
	check("v2", "one", time.Minute, true)
	check("v2", "one", 0, true)
}

func TestProviderCacheConcurrentFetch(t *testing.T) {
	var cache providerCache
	var calls atomic.Int32
	var wg sync.WaitGroup
	want := []string{"192.0.2.0/24"}
	for range 10 {
		wg.Go(func() {
			got, err := cache.get("v1", "source", time.Minute, func() ([]string, error) {
				calls.Add(1)
				return want, nil
			})
			if err != nil || !slices.Equal(got, want) {
				t.Errorf("got %v, %v, want %v, nil", got, err, want)
			}
		})
	}
	wg.Wait()
	if calls.Load() != 1 {
		t.Fatalf("got %d fetches, want 1", calls.Load())
	}
}
