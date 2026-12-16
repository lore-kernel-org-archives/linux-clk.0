Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797437349;
	b=hbrXFTzbj09R1jTA1A1WH8T6UiXbEq9H5Rrh1tek3sG860NVVxi0Vr2++2/gO13Grqqn
	 bc+/fEoFXoRa8eY0eT5LhEuhU1Uy9i2aeWV38piS+zFxLI4aDftqX/fW/qCvkCLX8KWY8
	 ApFyCjkSBS1Wg4rJMTyFOyrR5GSCVccbm4dm/XHi4fNQb1MTDkfypz/p8wxSc/adD7U2I
	 Gz0sBC91w7oPLolczxGBAzVHGxeNYOMcNVE83YkcxQGLNlRSkmSLpl3O96J5NuRhuu+92
	 OOAAcLcbKi3I+G5vwz1OioxVSamVY3T4BJCrzQOFoycGvXIwMXUSPLpD1bQuuiiNO7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437349;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=W9KZ++Q+1F0KpgE/DsRTgApmDRf5PErdN8wRsMvXb1Q=;
	b=hXsa+LfRrUXvr2daR6AD0p21HyTy7eN9WFdOfKRyn5rlIJHURIgFuOBFmnw3k/xVJmlj
	 eNm17ws7uugu0pyO7jmlojaIhjEYSQ46msJQa071+LGEipBH+i2q4pMRAF3s6nyxf2fnu
	 o1I7ERvTN/nm2pqx3SNZ5lN1ar0kZQVRlGQlLAYys4ET+2REYNpbBKhS9iKRgt2x71VNf
	 mApI45mFWRY6kEzCkuBrXkqmmaeT86dgZ5JYsW5iXt1RSwbWLt71Tmu5jD//Me3jG1Spl
	 /fpC3+yMS15IDxvjj+U336pyUWfAoyJ1c10EE2O31ezMzCSDTbhqHIoIGt3aAQ1Bh2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JC4MUpFX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E03AC606A332;
	Wed, 16 Dec 2026 16:09:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JC4MUpFX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797437348;
	b=hHXFWhiSNBT7yuYGm6ILD27A5D86EK7MRbM/oFgjmUxVbLze/xqd9ZDIeBtI422q9z5M
	 qIG3u2P0WV6E/4J5n30xNGCunG5FerS1YgjLI3j8CQ79qQbDbcsHUXDLA07+TJ4GHWzu/
	 DoHaLNvmY3BRhB5S5WmVaqmeiw0df3FSBuu15aY5P7reo45nd5/kwRjf0p7lEjGpzXZZ/
	 5ck7MBKkUcoWuCCN9dVPV/RaCFc/pWRiHq0JV1AysmngSy4KKIEFe+1roGOoC7rC4Sqrs
	 3Dh2kzspJjJEgbwLDgE3CDZW/ATw4O3NCN0ZGbymOX6XFUJrnvsFM4e3DafMwv1C8mw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797437348;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=W9KZ++Q+1F0KpgE/DsRTgApmDRf5PErdN8wRsMvXb1Q=;
	b=bMcPIR4kIF/1XqlSLqrRKCE763Qa4mRG/4DjG5aC01rX1bLgG2yApX6A2EYZz9aDRn/X
	 I1uzNpDQJ6ESA5ACh/vIt+fD2yefm3rN3Jf8dZuv5iXBHZ6ZN3w33efGyfQ9huy3ytaN3
	 W4RhwIv1OGhQXcUD7/CnVq69N6YIBo1cZfM47JL/RvnHkmEHRbF5pRcE3+UjNz2kmXSYB
	 ujAfVi5+q3xZhjpqthJXIep//U14yi4/4whkliiJKSh2uLFWWDHvDVDaOsYVmwFmupFc+
	 gU7Z5nrrNGzO3GmWLK54Hx3yHaWAn6/UZwFowgQTt3A9gR8Oi6yPM6QDbAhGLcS+Hpw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F284C1F01565;
	Wed, 16 Dec 2026 16:09:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797437348;
	bh=W9KZ++Q+1F0KpgE/DsRTgApmDRf5PErdN8wRsMvXb1Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JC4MUpFXECvqcSqdw8d5QbWnw5EEZp24iktlZ9vzX6t/Pw/qIyAe1Maq+j0sE5AWv
	 fAMpPgAXiJ7Z9xSbzvgkG5WFEQrgf3RRB7aqzBv5PGv1BfrCw4+xBpS9lWAhD8BSW+
	 8qz7qLI1yzsbRcuX9bAiMRGTqsWRnGS/huhgYOQz8tpMO5Q/Ck1XKQsRMEWGB0vF88
	 EkXVS961g0i8B+Y6x4P6l1FymUjcMUfcFBr94PrS0duhj6CWqEJBF/azSxOTx8LC+t
	 tkjRcIJNKvbbdS49pjLrkegbW6/6VCBoYcj/y1mmW48p39xT7tGPjtPJs9GI27U4r9
	 OXTDBBXOixaQg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 830FC547F4;
	Wed, 16 Dec 2026 16:09:07 +0000 (UTC)
From: Ishu Brar via B4 Relay <devnull+patches.brar.si@kernel.org>
Date: Wed, 16 Dec 2026 21:38:43 +0530
Subject: [PATCH v2 1/2] dt-bindings: clock: qcom,sm7150-dispcc: Add SM7250
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-dispcc-sm7250-v2-1-ce189b9695a8@brar.si>
References: <20261216-dispcc-sm7250-v2-0-ce189b9695a8@brar.si>
In-Reply-To: <20261216-dispcc-sm7250-v2-0-ce189b9695a8@brar.si>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 David Wronek <david@mainlining.org>, Jens Reidel <adrian@travitia.xyz>, 
 Taniya Das <taniya.das@oss.qualcomm.com>, Ishu Brar <patches@brar.si>, 
 Danila Tikhonov <danila@mainlining.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797437344; l=1629;
 i=patches@brar.si; h=from:subject:message-id;
 bh=nXBL0YcVAGGsB+WAK3qGjFpL7OIfEDNA9dpkUUp6lQY=;
 b=XMX3uyoF1RNUH95dQdaJRoxVFQ9XkuX358UC3BV+NzZBqkvdUQoJ3Dui5GLTg/LEyFDsj9E64
 iyrp0rGEMJ9A9krarsfNHA+aIxV1Tp/31IXTRNSA10F4ktnwBVtLabK
X-Developer-Key: i=patches@brar.si; a=ed25519;
 pk=Ds+E23E3ntzjPzuBDyVRkOouclcNI5k75R+N42yJtCk=
X-Endpoint-Received: by B4 Relay for patches@brar.si/default with
 auth_id=1189
X-Original-From: Ishu Brar <patches@brar.si>
Reply-To: patches@brar.si
Content-Transfer-Encoding: 7bit

From: Ishu Brar <patches@brar.si>

Add the display clock controller (DISPCC) of the Qualcomm SM7250 SoC
(Snapdragon 765/765G/768G) to the SM7150 schema. It has the same register
layout, input clocks, power domain and clock, reset and GDSC indices as
SM7150, so the existing header is reused.

Signed-off-by: Ishu Brar <patches@brar.si>
---
 Documentation/devicetree/bindings/clock/qcom,sm7150-dispcc.yaml | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/clock/qcom,sm7150-dispcc.yaml b/Documentation/devicetree/bindings/clock/qcom,sm7150-dispcc.yaml
index 13ab3359b592..d9dff857cb79 100644
--- a/Documentation/devicetree/bindings/clock/qcom,sm7150-dispcc.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,sm7150-dispcc.yaml
@@ -4,22 +4,25 @@
 $id: http://devicetree.org/schemas/clock/qcom,sm7150-dispcc.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Qualcomm Display Clock & Reset Controller for SM7150
+title: Qualcomm Display Clock & Reset Controller for SM7150 and SM7250
 
 maintainers:
   - Danila Tikhonov <danila@jiaxyga.com>
   - David Wronek <david@mainlining.org>
   - Jens Reidel <adrian@travitia.xyz>
+  - Ishu Brar <patches@brar.si>
 
 description: |
   Qualcomm display clock control module provides the clocks, resets and power
-  domains on SM7150.
+  domains on SM7150 and SM7250.
 
   See also: include/dt-bindings/clock/qcom,sm7150-dispcc.h
 
 properties:
   compatible:
-    const: qcom,sm7150-dispcc
+    enum:
+      - qcom,sm7150-dispcc
+      - qcom,sm7250-dispcc
 
   clocks:
     items:

-- 
2.56.1


