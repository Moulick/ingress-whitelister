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
	"sync"
	"time"
)

// Provider names are unique within one version of the IPWhitelistConfig.
type providerCache struct {
	mu              sync.Mutex
	resourceVersion string
	entries         map[string]*providerCacheEntry
}

type providerCacheEntry struct {
	mu      sync.Mutex
	cidrs   []string
	expires time.Time
}

func (c *providerCache) entry(resourceVersion, name string) *providerCacheEntry {
	c.mu.Lock()
	defer c.mu.Unlock()

	if c.entries == nil || c.resourceVersion != resourceVersion {
		c.resourceVersion = resourceVersion
		c.entries = make(map[string]*providerCacheEntry)
	}
	if c.entries[name] == nil {
		c.entries[name] = &providerCacheEntry{}
	}
	return c.entries[name]
}

// get shares read-only CIDRs across ingresses. Only requests for the same
// provider wait for an in-flight fetch.
func (c *providerCache) get(resourceVersion, name string, ttl time.Duration, fetch func() ([]string, error)) ([]string, error) {
	if ttl <= 0 {
		return fetch()
	}
	entry := c.entry(resourceVersion, name)
	entry.mu.Lock()
	defer entry.mu.Unlock()

	if time.Now().Before(entry.expires) {
		return entry.cidrs, nil
	}
	cidrs, err := fetch()
	if err != nil {
		return nil, err
	}
	entry.cidrs = cidrs
	entry.expires = time.Now().Add(ttl)
	return cidrs, nil
}
