Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797606407;
	b=C1RaLo/E1eUmtp6UlGm+RetotG0dRu0UqLejdC7UhCWvNVcLFSjtD1zcuv+LbUt72Zv9
	 SROyFGf0g4Fo4CSAhyx2iczG+04JTfnwrVmIVdOfcQbXv5HboZMVFlj6eki79ztPmbi5/
	 HYM0R0J2se0UVQfvzEdPC+c2G0rrB3tZxlJZYJFQuhRZTo8YnIHSyXdnNVcgMv1Re2mYx
	 p1xC9LSohY5ivLLwOUT9+Oxpf/QX/QP1zklOgzBbelGzXsJAJ23iCsmnZIsYZ+thlDeh2
	 MWJ7hTHUPR7KhL8lBBNTywAfmflw6n9qvMnISd2LTd58h7sa8iD2Z42w1v4KzHq+lpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606407;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MrF2dE1oAW16Ip+uZjkxSwqOFgZN5hqd//c0ni78aAI=;
	b=obK2Ih1/YvR4I20msZP3tTHOhi4NIh/mRF1t/w+fK5q1VPYEFN6Ek8XLjCqIhVfp549z
	 OFJ5T7kEwZWU6QGCWHdoWdE84StUoLPmDdqAmc24pqvKgBdCe9gpNGBAtOGdfMa2pcvTG
	 XwmOpivNa5OBvBQ4Ljdi9LR/lyPZYetad5XtNFB+jbqvVCH2KL1WS+cOwUMStXhgsokDz
	 mqO73Ok743p3Hnr+V5rdm5tW3UTxPf/IBdI0mw5K9giIYaa+IXVdoyJKZePA1sDNwWnbB
	 OLNjVAA4C0/W9V2zYe8W8S0qH5724iE5O2kg6mWh8bGXgIEbqH+vgoUWu8upPmAQXpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FwZ8KDmQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAA96606A334;
	Fri, 18 Dec 2026 15:06:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FwZ8KDmQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797606407;
	b=I5w9RoSorakfkyqKNxI3X92k3XxxU8mzLe40BWbv52++czSYXI96qkxfGVxhDlOkoyYB
	 mStXb2eMm9EDqd9ZWhfl5wyUTs4sDJbfrjFjMBvxcwqDlo1p/PmJGAlOTk8Bo8EZhK3i9
	 dhTqOgPf8FVnGhVyx2khVfqQkcqV/eb56JCV6QvS9+6/cTnVUPJNBkWuWewt+ksoikO7V
	 Xk0XiiQ3UygbpNE11H+iHHGn6yKQz5PChH9sTZFZyJvq/A/shDCaZDfsHKDRLL1B0kCdm
	 uBJIebz6cdYWsIlRxLtvqEBbPqtsNOfzZk/Uh/fXE9mIrsnMvMU34kFQ8G5YQMCV+lw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797606407;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MrF2dE1oAW16Ip+uZjkxSwqOFgZN5hqd//c0ni78aAI=;
	b=tHUraRVQupTWlqG2ZDjZWxAFxF8sjG4MZEeQQCnC3bZI8UE5Ky7vk3CNVZ8u7ifKPHRV
	 swrgv+BJhegBCmwKlUHQv/u+k3rfdIh8r8hZmvuxXixAGzuDpkil5MegDVXWa/6ICv8X9
	 FP8gjbKQhNmiQcojUAdYH454VcwwMzWvEmtFd9FicAxx6Xyi93xjYk/zroRcaaeDpFU1U
	 N/BnfAaF55EScHLx99tkTe9ugIt9datQ5aWj0HeB3+/kYg4FKQIMoOOvbwe+A++8bYxaX
	 3GSlAc1Bl7RQg2T/05Qqow0dZVCmdLWTuZ5PdPmp7hL08vm/cw5w57wLXaCZEi5fAlQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D84EF1F00AE9;
	Fri, 18 Dec 2026 15:06:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797606407;
	bh=MrF2dE1oAW16Ip+uZjkxSwqOFgZN5hqd//c0ni78aAI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FwZ8KDmQqRv1GqpYFyWwMUvxDr8/KNmAr//69eEzi2+6zAaAGWTYIvJCIku8X76W9
	 zDI7G44q1BfRRzrhMJzY7DBTobTt4CzF13mveqnj4NBxFrnbO1n+nqtbNgLOCFl598
	 DgfKcSkkEIP+YSwtq6JWkTXtWW7GspNywsriN8sQmwhMz3EMOqpdpZR37OMT28snSZ
	 +M7ytY8F6uTsBsVHC62TkL/wF4RYXedWc8d0iHBFp9NqFuvGWsFSr/5YIWzoLy5lWP
	 qGejFgQRGVif8wOUhHWraniwHaqadjty3XS51wjK8dJ1XmPgV8iOsPgqW2MzOKXYEy
	 7psxwCMxVPUgQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 64F075537B;
	Fri, 18 Dec 2026 15:06:46 +0000 (UTC)
From: Ishu Brar via B4 Relay <devnull+patches.brar.si@kernel.org>
Date: Fri, 18 Dec 2026 20:36:31 +0530
Subject: [PATCH v3 1/2] dt-bindings: clock: qcom,sm7150-dispcc: Add SM7250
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
Message-Id: <20261218-dispcc-sm7250-v3-1-c0012a85e5d7@brar.si>
References: <20261218-dispcc-sm7250-v3-0-c0012a85e5d7@brar.si>
In-Reply-To: <20261218-dispcc-sm7250-v3-0-c0012a85e5d7@brar.si>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 David Wronek <david@mainlining.org>, Jens Reidel <adrian@travitia.xyz>, 
 Taniya Das <taniya.das@oss.qualcomm.com>, Ishu Brar <patches@brar.si>, 
 Danila Tikhonov <danila@mainlining.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797606404; l=1845;
 i=patches@brar.si; h=from:subject:message-id;
 bh=n4rqzxtxcWsmWXDWCwIHjEQrRYnwrI6GTYOO6uzAK/A=;
 b=oZ1dhxHUd+5cx+qD92ruZvafk68l20/xOkcPFLRJI9hpveXtYkI1iDf3U611ky4wA0dhCfw2G
 3+SQfgDX3fVAdxuuE70i5qg0htPdU2PkxEKJiYaWshVYY93Dp+cFaom
X-Developer-Key: i=patches@brar.si; a=ed25519;
 pk=Ds+E23E3ntzjPzuBDyVRkOouclcNI5k75R+N42yJtCk=
X-Endpoint-Received: by B4 Relay for patches@brar.si/default with
 auth_id=1189
X-Original-From: Ishu Brar <patches@brar.si>
Reply-To: patches@brar.si
Content-Transfer-Encoding: 7bit

From: Ishu Brar <patches@brar.si>

Add the display clock controller (DISPCC) of the Qualcomm SM7250 SoC
(Snapdragon 765/765G/768G) to the SM7150 schema. It has the same input
clocks, power domain and clock, reset and GDSC indices as SM7150, so
the existing header is reused.

The two are not compatible: SM7250 has a Lucid PLL where SM7150 has a
Fabia PLL, with a different register layout and rate, so it gets its
own compatible.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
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


