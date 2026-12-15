#
# SPDX-FileCopyrightText: Copyright (c) 2026 Contributors to the Eclipse Foundation
#
# See the NOTICE file(s) distributed with this work for additional
# information regarding copyright ownership.
#
# This program and the accompanying materials are made available under the
# terms of the Apache License Version 2.0 which is available at
# https://www.apache.org/licenses/LICENSE-2.0
#
# SPDX-License-Identifier: Apache-2.0
#
# Portions of this file were generated with AI assistance.
#
package authz

# important to ensure that unknown workloads with no policy are blocked by default!
default allow := false

allow if {
    # Check if method ID is allowed for given user.
    input.method_id in data.allowed_method_ids[input.spiffe_id]
}
