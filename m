Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797678127;
	b=LBN50qgWDrts4OuG+kv/HKdwqaCdlNP0bNIv6goPmpS1WyVg64rnd5/sB/nVHJ/t6cAC
	 rVKrU70N2JmitjHD0VUx/aC59pPndOQxNJeKLFVU1htT1dQgSpF4LP6U3akJrNLyVVvne
	 G8tMzuXUBcnVIZQCQWXGtXeug9erT0hLVzssZFYI2Flp1750N+ixYsbmR0oJWCrWFuwNa
	 yXOSHQUSdTBEhnGkx7T1dB3TdvazmE/+TgoScSwKSO/TgyJi/vQGanbnI2Vw4AJgGUfPE
	 +1p1mZQRWfZJC7U1xo1N0OBx59Ht4cT3KiC6trbpmg8sTltc4EA7/z7l6hj6kUXMj6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678127;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XzqLsfYVwy6B5daBm9Q7F9h+qUVhTcDwKuzmoHDyZPU=;
	b=vdljSX9h04aEUu/2V07JLAVKsUFLiDpcuVO6fZGQWhnXh4hVovuhNNvalLSaSnaIDz89
	 BHeTzjoGHf0IPp3B0BCzk+o5eJdBozmX7AuC7t/tSDfZoYLxYOZwRxNGLnzYvXwbW8oja
	 d7hboFtCRvORlpsJiX/OkF7uf6Nvno0NcmaUymfuckBDitFRz+ardCKuAmM0vPDPAR/fm
	 nGUMO2M3jUZQgx9M+MwirSlSqgpb6CrqLN1wEJSeYZnLxuUXvjKNKG4O9Zijv4bZwlQ4/
	 ntnzz1iMwfK3xw5McIntWhV0fOm1+itEVKSWQgDyV7GJ47MjyBmjkGWdA1iCeoJX7dQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jTBGAB8s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E1CE606A337;
	Sat, 19 Dec 2026 11:02:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jTBGAB8s
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797678126;
	b=YhYMEa3oYyBRhgDC6/dPSGTqwtYMCVT7OKCQdbHnhOpwCvoyl88MrbgluovXyJduSXo4
	 zOzOPANZrL27c4W/xYej7+TimNTJ+q6Mi6mE9iLLqrzRo0IKmmKhs19VXTsQTcbMSzqxI
	 bnaZn0dM87KevvRfdkZrEDwkC1eryK9seztrhy2K6sRzxZO+CAH8RJwqKMAb6kj3qLgXp
	 00PbiovHCZmF007VRj1Y+3pFo6a3ZQLiUnA9B87V0eRFPFG1PehHvmDDjlHXu89jCr0ON
	 qL3WeuujrMrlZUDn1flaFboGMOvgEpmgbQVRSpQOwabWgDJitMxB7e23GgwrB2xKgbg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797678126;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XzqLsfYVwy6B5daBm9Q7F9h+qUVhTcDwKuzmoHDyZPU=;
	b=H58alPVAgPa4YeBk3yde6IiGD52KnDApRY0TQJeVk1unoF6Pf49vIHxKn1UTopzzFALj
	 2WHA5aey5sXkhbiskfdC6zroVqvHiJbrp8IqyzL+EKNsgvtFtohWTqcTVZMSt95NmTL2b
	 ce8s5+KAyvg5Z6pScGyLvml7e7tkim+CjHQ/M+4Q2qstAz6SYIabDA5dIhSvoBWQ5fqPt
	 BUeHwdGb9AjVfPI6b+XTDCoEwoLBeaYm/wV7dXo4yDgPY1ytnURpzz4qFnapaGzafMRaB
	 2L187w6Xu9Ku0/+Err8ptr+mVPyrTymWxRPm8I9+2lJtgiamx+Dp+E3uPXcdnd6JSEQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 28F961F000DA;
	Sat, 19 Dec 2026 11:02:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797678126;
	bh=XzqLsfYVwy6B5daBm9Q7F9h+qUVhTcDwKuzmoHDyZPU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jTBGAB8s+A19e0L2UXqVePyTtWSJ/hV9fJhqKrJtgxUD9DTp71AM+Z73GN7hVWow1
	 54A0v6sQKfIWZ8TSv/N85kymiY4B6s/JKmLjT/FScr0S4BPt/sHoJOENA922aS876H
	 uaVbzrQ951EKj6Y/7UA8AnzvShVz7rZI+Af5Q+pc+4ef8SUhwu4MYeAA6DKeVVp8zl
	 sCec31sy3iHgdaMLsqJObZdhomU9K8nDBedPrPfMu9siCWMYfyuy3DpPmDEbaaptda
	 ayYYx2a2/cbWBFIvXXtpe6b/O4u5oNW/kOwsMT5WmV+kk/ZNh3MW6VXc9oFJ5iGYx4
	 abqAX/D1V6m7g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AB5B455832;
	Sat, 19 Dec 2026 11:02:05 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 11:02:05 +0000
Subject: [PATCH 1/2] dt-bindings: clock: amlogic: Add SC2 PLL and
 peripherals clock controllers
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
Message-Id: <20261219-sc2-clk-v1-1-89127d2e7feb@gmail.com>
References: <20261219-sc2-clk-v1-0-89127d2e7feb@gmail.com>
In-Reply-To: <20261219-sc2-clk-v1-0-89127d2e7feb@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Yu Tu <yu.tu@amlogic.com>, linux-amlogic@lists.infradead.org, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797678126; l=1644;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=ZFMOOiZ4Ft0+Ycg11/zv252Ps54hhPYUKND6K7srhBA=;
 b=jg4ddVvZ3XZX5REosToZnZf9KHOrk8wqJ+aJeQJPinbwXMbPLpfi84+1O4Egs/1ZLsddJ+Umt
 MME10+Smt0fCaGKpfGIfGizHLewgpc6nLFNoELyztrP0XULuPnXkOIq
X-Developer-Key: i=msingh2127@gmail.com; a=ed25519;
 pk=ovdfAebwOSneWpC4XMCc7d3WfD6+yQ/WxX4HXjHzoWc=
X-Endpoint-Received: by B4 Relay for msingh2127@gmail.com/20261216 with
 auth_id=1898
X-Original-From: Mayank Raut <msingh2127@gmail.com>
Reply-To: msingh2127@gmail.com
Content-Transfer-Encoding: 7bit

From: Mayank Raut <msingh2127@gmail.com>

The Amlogic SC2 (S905X4) clock controllers have the S4 register layout:
all SC2 clock and PLL registers are at the S4 offsets. S4 additionally
has the demodulator and ADC PLL clocks. Reuse the S4 bindings and clock
indices for SC2.

Signed-off-by: Mayank Raut <msingh2127@gmail.com>
---
 .../devicetree/bindings/clock/amlogic,s4-peripherals-clkc.yaml        | 4 +++-
 Documentation/devicetree/bindings/clock/amlogic,s4-pll-clkc.yaml      | 4 +++-
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/clock/amlogic,s4-peripherals-clkc.yaml b/Documentation/devicetree/bindings/clock/amlogic,s4-peripherals-clkc.yaml
index c229e4f0c1d9..cef864420fc6 100644
--- a/Documentation/devicetree/bindings/clock/amlogic,s4-peripherals-clkc.yaml
+++ b/Documentation/devicetree/bindings/clock/amlogic,s4-peripherals-clkc.yaml
@@ -12,7 +12,9 @@ maintainers:
 
 properties:
   compatible:
-    const: amlogic,s4-peripherals-clkc
+    enum:
+      - amlogic,s4-peripherals-clkc
+      - amlogic,sc2-peripherals-clkc
 
   reg:
     maxItems: 1
diff --git a/Documentation/devicetree/bindings/clock/amlogic,s4-pll-clkc.yaml b/Documentation/devicetree/bindings/clock/amlogic,s4-pll-clkc.yaml
index d8932ec26ca8..4f5c6ff63b54 100644
--- a/Documentation/devicetree/bindings/clock/amlogic,s4-pll-clkc.yaml
+++ b/Documentation/devicetree/bindings/clock/amlogic,s4-pll-clkc.yaml
@@ -12,7 +12,9 @@ maintainers:
 
 properties:
   compatible:
-    const: amlogic,s4-pll-clkc
+    enum:
+      - amlogic,s4-pll-clkc
+      - amlogic,sc2-pll-clkc
 
   reg:
     maxItems: 1

-- 
2.43.0


