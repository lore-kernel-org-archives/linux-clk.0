Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.92.40.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646117;
	b=IrDx3s15EOBboi27hpHjdu9CyUyO6MnSvmlRdEP+BZGvrNqNUWJLy2Pr+Ap6PHVY7KFG
	 doU9D4joer2258SG+VbfgR5OuercdUM64DCrn4tjbBT0l7O15OYINgpe+jXWpljMRs1Ll
	 sMzDRvfnEFPLLW2ZlEvL/eUzp9Sbr2PmKiLZPnizn2GYJF8fm/TkUgFJG0LtugmMCJqoe
	 VUtu0BJQ+CmQIyWRvPU1PsEdjoOkJBlp6QNCvL9YJ1MUe7pvUp0+qTpaW3dgtleXn1nHU
	 FCdElNQx3o/4D4HV8tmfIbskdMbOR7jwOcLy2SZxbPdCRWl7VAeSMyLq3rMxMiFvI/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646117;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=hIOYWhc8LTb2RaXmYESgiQY2IAo/ol3iPh2G6z3/LC8=;
	b=kk1/OMvsl35AqITxeKHBZZfvn3YD9o8s8VZ0Fa8C+kjrQ4pHFZpMuqOlqRB8v7XpwRXz
	 Q+Eiolwfzr7gRZweWXsuN1gpUgTB7kFkyE8D6RsyH+S+XCliA3FuKNi4srvfriBJ8n6ym
	 r3SEXJxuehVbEoxJvFJFWfFbDbZ8cAPxPULjMCzUBejj6hGEn1/jueqe4XNAxJfamOWDu
	 UHcSEtNClSIW3x5JxYUubWq3H/FgpX7myHLSJikHqregzdzoM+82hfRD0krU0qXp3p0l8
	 dTVIaXx6jQYhb1peAR6+vQ5t+KPf1H8lEVqFMtZHPnWReCmZUWU1hjLVe/BeTwJKP3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=thorsis.com;
	spf=pass smtp.mailfrom=thorsis.com;
	dkim=pass header.d=thorsis.com header.i=@thorsis.com header.a=rsa-sha256 header.s=dkim header.b=gqe+ukyc;
	arc=none smtp.remote-ip=217.92.40.78
Received: from mail.thorsis.com (mail.thorsis.com [217.92.40.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6064606A336;
	Mon,  7 Dec 2026 12:21:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6064606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=thorsis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thorsis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thorsis.com header.i=@thorsis.com header.a=rsa-sha256 header.s=dkim header.b=gqe+ukyc
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 934491497C18;
	Mon, 07 Dec 2026 13:21:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=thorsis.com; s=dkim;
	t=1796646121; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=hIOYWhc8LTb2RaXmYESgiQY2IAo/ol3iPh2G6z3/LC8=;
	b=gqe+ukycTa6MsiM9kbz3zOX+YEr6FQwZbpf6nai98d812KMcAoBYV56DxZ6XO6hw4imsbK
	uPekf6HPm76huGiJGh1epbQ19XInz455FHfDLm12E/osUCHlEZgA6Y2UhKNnMlIpgNGHcT
	1WYskzTNQAOY2jXsdCqKGoDsKYWK1cWPcdk6Knog+SnG5ZPyf1jRBWQ4na3KQ4toV+bQPn
	rSqFWT6pXdrOT36J5SP5zWfUtihYtK10e/Xmq7e5xe1mqeOS11a9iyIXt32ya7iikWGrQh
	vsYTM8iy7aCZldblcLF5pvFN1MbLQOhPTBYJ+KRRiCXP16xDAYgx/rLmza7PIg==
From: Alexander Dahl <ada@thorsis.com>
To: Claudiu Beznea <claudiu.beznea@tuxon.dev>
Cc: Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Ryan Wanner <ryan.wanner@microchip.com>,
	"Rob Herring (Arm)" <robh@kernel.org>,
	Claudiu Beznea <claudiu.beznea@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-clk@vger.kernel.org (open list:COMMON CLK FRAMEWORK),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Microchip (AT91) SoC support),
	linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v5 16/16] dt-bindings: clock: at91: Remove old PMC definitions
Date: Mon,  7 Dec 2026 10:15:42 +0100
Message-ID: <20261207091603.37152-17-ada@thorsis.com>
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

Those were split up per SoC and are not used anymore.

Acked-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Claudiu Beznea <claudiu.beznea@kernel.org>
Signed-off-by: Alexander Dahl <ada@thorsis.com>
---

Notes:
    v5:
    - Add Reviewed-by (thanks Claudiu)
    
    v4:
    - Added Acked-by tag (thanks Rob)
    
    v3:
    - new patch, not present in v2

 include/dt-bindings/clock/at91.h | 32 --------------------------------
 1 file changed, 32 deletions(-)

diff --git a/include/dt-bindings/clock/at91.h b/include/dt-bindings/clock/at91.h
index f2a7b7d39c0d0..ebc41cb4edb92 100644
--- a/include/dt-bindings/clock/at91.h
+++ b/include/dt-bindings/clock/at91.h
@@ -14,38 +14,6 @@
 #define PMC_TYPE_GCK		3
 #define PMC_TYPE_PROGRAMMABLE	4
 
-#define PMC_SLOW		0
-#define PMC_MCK			1
-#define PMC_UTMI		2
-#define PMC_MAIN		3
-#define PMC_MCK2		4
-#define PMC_I2S0_MUX		5
-#define PMC_I2S1_MUX		6
-#define PMC_PLLACK		7
-#define PMC_PLLBCK		8
-#define PMC_AUDIOPLLCK		9
-#define PMC_AUDIOPINCK		10
-
-/* SAMA7G5 */
-#define PMC_CPUPLL		(PMC_MAIN + 1)
-#define PMC_SYSPLL		(PMC_MAIN + 2)
-#define PMC_DDRPLL		(PMC_MAIN + 3)
-#define PMC_IMGPLL		(PMC_MAIN + 4)
-#define PMC_BAUDPLL		(PMC_MAIN + 5)
-#define PMC_AUDIOPMCPLL		(PMC_MAIN + 6)
-#define PMC_AUDIOIOPLL		(PMC_MAIN + 7)
-#define PMC_ETHPLL		(PMC_MAIN + 8)
-#define PMC_CPU			(PMC_MAIN + 9)
-#define PMC_MCK1		(PMC_MAIN + 10)
-
-/* SAM9X7 */
-#define PMC_PLLADIV2		(PMC_MAIN + 11)
-#define PMC_LVDSPLL		(PMC_MAIN + 12)
-
-/* SAMA7D65 */
-#define PMC_MCK3		(PMC_MAIN + 13)
-#define PMC_MCK5		(PMC_MAIN + 14)
-
 #ifndef AT91_PMC_MOSCS
 #define AT91_PMC_MOSCS		0		/* MOSCS Flag */
 #define AT91_PMC_LOCKA		1		/* PLLA Lock */
-- 
2.47.3

