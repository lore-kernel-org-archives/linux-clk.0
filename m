Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.92.40.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634975;
	b=GqRsH4xjqu3CGc3t4D86q6YPYUFV4mHFGiSYu5mN2WwvcF5xJxwq8muZhY8Ul+mRS8qh
	 taVcorUojjxsVhgNYXB1P/nxf7c2v0ThWnlDd/CMvcYYiAeIC80sS9EC0jYcE9jrLuxUF
	 odUuF7KAewvapPEWfJP6wuiD1lMTIQnG3/qA27oS2Nyv4CmsGIqVwYKL3WPFMo/FSEokK
	 w9J6puwfjY1rW1++SpK1KcxPHCYvelWK736txQonhXG2Y+6UBhcg+rx50L8qIIHU6JQpj
	 pC3bFyzcnx6VzjoQCViNlnttamWTtf+sqr2ROVbQMoQh/6aGWsSjSdYXIyKvqVbp8kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634975;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=TlEgGtbZd88b9n8Yg7K/WY4Kan7z7eGoiJ0DZAuwscg=;
	b=t+Nl2skhBd5pv+ygHCTgVoj3SHADUQ/uyg4Bi26+bSGHRFvbYtKXvmzfcrmdYHpbw954
	 Qk9p5mi5DBPfiLOppwCk5FLKWyNA80ikLpO6NpFz6FkRWEypRx0c9K/FQt1UUryxFKivr
	 2U/f60cPExHnG/rJrCsMVX+dlmTaRYR0LPDlhVqf0qa5cVWzrX4MUYnEamlFmghWBODxh
	 ph93y3dSLOJATkryIJz44brzykYY4rWLLL+n01jW08txjAdTXh8ZGBoWc5aNmyNvVr95k
	 ts118kYSOCn1OLo+uzkeeOOtXbca1raOodkb49xBqsLretZXOf4tKl7qNbzVClVyhgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=thorsis.com;
	spf=pass smtp.mailfrom=thorsis.com;
	dkim=pass header.d=thorsis.com header.i=@thorsis.com header.a=rsa-sha256 header.s=dkim header.b=IzPUdGHJ;
	arc=none smtp.remote-ip=217.92.40.78
Received: from mail.thorsis.com (mail.thorsis.com [217.92.40.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48EAA606A324;
	Mon,  7 Dec 2026 09:16:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48EAA606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=thorsis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thorsis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thorsis.com header.i=@thorsis.com header.a=rsa-sha256 header.s=dkim header.b=IzPUdGHJ
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C7A9B1497B31;
	Mon, 07 Dec 2026 10:16:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=thorsis.com; s=dkim;
	t=1796634980; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=TlEgGtbZd88b9n8Yg7K/WY4Kan7z7eGoiJ0DZAuwscg=;
	b=IzPUdGHJGTC+J50A9AhFIKwh3TO2sZfku+Z6jw27m7NKcAYBFku68fQRAhS+X/2BA1KBu5
	uXU4KlRhAKtrYpfnlNlSly6Eb+aPY5TPAEXz3nPi6VO6QO9LJcXCSEXLWE0e0xMvDatY2l
	m8J00DFTLBH3yvsCkWptS4igtMfGnPMaIGs68iUQonsq4SZBRCZI3hPrVh0OwViJRi+S+G
	SIvWWLn5qWVGdy450CheLItHCpEExvsYuLvVknOYLZu5Ll6IJi14F9AAXN+Ox6eBdEqKIQ
	pv7z0ZyJZ4ofJ59Fv1WaG3AZSGDBpeYNRbYDsi8+KK2ON4BYUWgl8jUxIVQ9fg==
From: Alexander Dahl <ada@thorsis.com>
To: Claudiu Beznea <claudiu.beznea@tuxon.dev>
Cc: Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Ryan Wanner <ryan.wanner@microchip.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-clk@vger.kernel.org (open list:COMMON CLK FRAMEWORK),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Microchip (AT91) SoC support),
	linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v5 03/16] dt-bindings: clock: at91: Allow referencing main rc oscillator in DT
Date: Mon,  7 Dec 2026 10:15:29 +0100
Message-ID: <20261207091603.37152-4-ada@thorsis.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207091603.37152-1-ada@thorsis.com>
References: <20261207091603.37152-1-ada@thorsis.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

The main rc oscillator will be needed for the OTPC to work properly.

The new index introduced here was not used on the four affected SoC
clock drivers before.

(There was PMC_CPU in the old bindings with the same value, which
slipped in by mistake and was never used in code, only present in
old header.)

Link: https://lore.kernel.org/linux-devicetree/20250207-jailbird-circus-bcc04ee90e05@thorsis.com/T/#u
Signed-off-by: Alexander Dahl <ada@thorsis.com>
---

Notes:
    v5:
    - change index for sama7g5 and sama7d65 again, the value used now is the
      first free slot, avoiding allocation changes in the driver (patch 5).
    - amend commit message with context from review
    
    v4:
    - change index for sama7g5 and sama7d65 after re-adding unused PLLs in patch 2
    
    v3:
    - adapt to different base changes, added lines are the same
    
    v2:
    - new patch, not present in v1

 include/dt-bindings/clock/microchip,sam9x60-pmc.h  | 1 +
 include/dt-bindings/clock/microchip,sam9x7-pmc.h   | 1 +
 include/dt-bindings/clock/microchip,sama7d65-pmc.h | 1 +
 include/dt-bindings/clock/microchip,sama7g5-pmc.h  | 1 +
 4 files changed, 4 insertions(+)

diff --git a/include/dt-bindings/clock/microchip,sam9x60-pmc.h b/include/dt-bindings/clock/microchip,sam9x60-pmc.h
index 050e5e774b274..830e247ba2532 100644
--- a/include/dt-bindings/clock/microchip,sam9x60-pmc.h
+++ b/include/dt-bindings/clock/microchip,sam9x60-pmc.h
@@ -10,6 +10,7 @@
 #define SAM9X60_PMC_MCK		1
 #define SAM9X60_PMC_UPLLCK	2
 #define SAM9X60_PMC_MAIN	3
+#define SAM9X60_PMC_MAIN_RC	6
 #define SAM9X60_PMC_PLLACK	7
 
 #endif
diff --git a/include/dt-bindings/clock/microchip,sam9x7-pmc.h b/include/dt-bindings/clock/microchip,sam9x7-pmc.h
index 292c5873e101e..58d2a08116795 100644
--- a/include/dt-bindings/clock/microchip,sam9x7-pmc.h
+++ b/include/dt-bindings/clock/microchip,sam9x7-pmc.h
@@ -10,6 +10,7 @@
 #define SAM9X7_PMC_MCK		1
 #define SAM9X7_PMC_UPLLCK	2
 #define SAM9X7_PMC_MAIN		3
+#define SAM9X7_PMC_MAIN_RC	6
 #define SAM9X7_PMC_PLLACK	7
 #define SAM9X7_PMC_AUDIOPMCPLL	9
 #define SAM9X7_PMC_AUDIOIOPLL	10
diff --git a/include/dt-bindings/clock/microchip,sama7d65-pmc.h b/include/dt-bindings/clock/microchip,sama7d65-pmc.h
index 08581418b9115..4105dac124c8a 100644
--- a/include/dt-bindings/clock/microchip,sama7d65-pmc.h
+++ b/include/dt-bindings/clock/microchip,sama7d65-pmc.h
@@ -18,6 +18,7 @@
 #define SAMA7D65_PMC_AUDIOPMCPLL	9
 #define SAMA7D65_PMC_AUDIOIOPLL		10
 #define SAMA7D65_PMC_ETHPLL		11
+#define SAMA7D65_PMC_MAIN_RC		12
 #define SAMA7D65_PMC_MCK1		13
 #define SAMA7D65_PMC_LVDSPLL		15
 #define SAMA7D65_PMC_MCK3		16
diff --git a/include/dt-bindings/clock/microchip,sama7g5-pmc.h b/include/dt-bindings/clock/microchip,sama7g5-pmc.h
index 27668634b0a2b..d0cf7d521bf0a 100644
--- a/include/dt-bindings/clock/microchip,sama7g5-pmc.h
+++ b/include/dt-bindings/clock/microchip,sama7g5-pmc.h
@@ -18,6 +18,7 @@
 #define SAMA7G5_PMC_AUDIOPMCPLL	9
 #define SAMA7G5_PMC_AUDIOIOPLL	10
 #define SAMA7G5_PMC_ETHPLL	11
+#define SAMA7G5_PMC_MAIN_RC	12
 #define SAMA7G5_PMC_MCK1	13
 
 #endif
-- 
2.47.3

