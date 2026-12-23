Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798002135;
	b=ytijKBZUdxaOc+3jSFOvdfdjkia2pDplU3zHXTE5tTgC2eNteR44ExPOyGKcTem9Dwd5
	 cp8QmN3Gw28Jhq0f+TPPSjWKSGG8HJ6I7KuU470HnnIJ2BJl3BvbrWB4HmVv1nltloh1m
	 ULBQF2X7GLGYlhzbSe4EXFq456O0alglOXZlTEYp4npzjFvI0Un+Rcz4z/qJ7XoxPY6iF
	 cjS8yacDCO3cmxgtBZuoSbaI8shN6NVXu83R4tdbnja1ABMa/xL2d+PgvYJed8lMib4SR
	 EfYk1MdyxYJJ1VjqUpqldvSfs8soxFo0yobt0GI7W4Jhixztq9AI3k8pS59PMaGZ9qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798002135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ULVLom+3vx2Gqt3tbWR4FyL6QATEUzCMqhbsgXsv8WY=;
	b=J9qrvTg785LNyX/PZNan88oMxyWyZrsRlqiRuxwC9j5hyu6YTX5AmDFS2NpgbcdlTK5Q
	 59QJD3PEY+dJEwb5O0UARupFVfPmP1D2myutHZDMCGgEbU18dgCAEat67Z/3mvMaFqW/K
	 4marORq+JnY4jOb9Hu9FHHQhpeyuuZUCLLwCeVbjsDYDKgE44xKEyivhkUc04hQSEYej4
	 ZwbznQaWA/ISnRM42I6Ht3B0V0kIsw2n9s5pkgjAE+Ac4xBVAz6jkwOq4Drliuj+2HwZ6
	 vnp3Ds/4B2o+8c6aKVgsXMyz5SQ5/wnHtI5iin5+RAxWC9TfN+KGbwTGqCANQBQIDGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=QnvtetmY;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A913D606A334
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 05:02:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A913D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=QnvtetmY
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce15b24ec2fso586190a12.3
        for <linux-clk@vger.kernel.org>; Tue, 22 Dec 2026 21:02:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1798002134; x=1798606934; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ULVLom+3vx2Gqt3tbWR4FyL6QATEUzCMqhbsgXsv8WY=;
        b=QnvtetmYTyUrQc5nwzhhhwO3KM/QV7sd7S3szSP1XpHXSS9rqcFq8LvzOqACTaPX/D
         B6r4Hxf2Q5bICD3CxZq6OeFy19PwAaSLpASfl09filV+E3PYIOFpzHwaSxd7dtBbuRiE
         pkInUa88XzG1pYaJK2jQ0GLQGU6TRvc9HpKzC5lejJK7Bxehwg+BH3SaQADQ/1Jh7ZjF
         DPKqUvZHFKYhALQhFjCCIY93DvSwKFBWQBS+mhqOJ2xQfuJi1YaXuwit/si3LNk/00FN
         tg8Qi1KCtoEMzvCmepoliUQtRc+Ci5cdJG1zfYaLNdfuh/DxjgmXL3+S6Yflk9PpED6f
         vS5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798002134; x=1798606934;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ULVLom+3vx2Gqt3tbWR4FyL6QATEUzCMqhbsgXsv8WY=;
        b=QFDuA1SPo/+sV9GYiCJBhu5cdIok9AC14GcVGWcFksJ7niKlcQvcCa0rMmiZxs4CkE
         T3/yom+K9gN+ID+NybLgrLMVALMtM6+q9aQbdTepE5VdM53qNqiaxzKcW6r+3alqDYOk
         vvAKX4Ja17Rv9L4qYw0OAYK5Rjq2uqpVYrz0+Oypo1yIPpu1GET32hMO43uCg0vKleP5
         QEcF6ZlYTc2osqllp06uC9bbl0mFXN8UqDtdusG/cYCItXrV3nMzaqa1sSyZ0kPqeiGV
         bNihHHL68bpiuqK8o99GOi2tuB4bRVmJDoFCMkGIqBxkagMCynNSD80r2kGVuZaOUtVG
         jLNA==
X-Forwarded-Encrypted: i=1; AL+hErHHry9Lh6ZJ+QnkJ/WDgQuORXhosqfuqRUaK4GGAV7mQxUJQ6pmkWlREkCG373kBz3ZY6OxD1kORLc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrTZMLeYu0rYlhZMCGguN0RlPwpvPzR5653kBO+j0TlmrUxnrV
	9gKXccxziCK2CL+pRxxzK7hVAajoh6ezNiIXY1UZ7DUNrBW8t9aakjD9UZGIuEWll5Q=
X-Gm-Gg: AZFdTZeaCyMZxs3kjWNViKc75VLmA7qTYbienHgi/o0NAks6/2j+rVN3Ov+urdgS8/B
	kQhLkbfcZx3dU9fbmFvvtgrihDF5JDzCbU+vHx9HLvrjYz6MdBYMZ9Z0ozqfXfpunNya1MZd1zd
	AD0dD0tlA57dVCTuU/tKG4zB01W0AK8uBHO/TjFe7WZw4PxPM7Uh2kfzqK0Q3iBxoBwNZM/wViM
	dLyXn9iKm1PS9Xd6/LaPd9IQNmc6lYyvsRPi3UUiuDOB0x4Iluf4lT4KUDjdR/iVTJvfU+nRu3a
	IawA2Jmw7ihR9fCyFn20s+5qB+ZKWFHBfXUPsZEiIld8uXRMWTWFtFNX+5o1d7UPuFuvRGfcFCk
	W++Y99Dae+u3PLHVJBGWob1I/kY/KrC4sF5zsI7wiuya/sLosDKNHYB4IO5G03DHKpOKwEV4A/b
	38urdUmLm6+xQBmuq/+QZ0ITsAbcKrxILZBZUCUbbQZJ2nF40yglOBmCIxO/Kp5MWoaf4k2UY7a
	naPxinpDz92IpZBWvVQ/0Wnma6S3LWLbRVjnAOi29DxPSCyiJbyTA8nIUXz5qRbad7V/rZZCN7j
	UZSrKYP8q+2VoJteDTY+gxjPGoPv5ybCN3+g2YnWJvqAWjqEhvdhrw5ES3GzIGn4BI9M1W7PL8M
	YB73Du3h0AMwCmvb0oTc2PJwSd4/FuVZoI/o=
X-Received: by 2002:a17:90b:5185:b0:3bb:a327:a34c with SMTP id 98e67ed59e1d1-3bbbb7dab94mr3845577a91.47.1798002133851;
        Tue, 22 Dec 2026 21:02:13 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm14653387a91.14.2026.12.22.21.02.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:02:13 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-aspeed@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] dt-bindings: clock: ast2600: Fix PCIe reset definitions
Date: Wed, 23 Dec 2026 05:02:12 +0000
Message-ID: <20261222205600.1-1-william@wkennington.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the AST2600 datasheet (SCU040 Reset Control Set Register #1),
the PCIe reset output and output-enable bit assignments are:
  - bit 21: PCIe device PERST# output enable (active-high OE)
  - bit 20: PCIe device PERST# output control
  - bit 19: PCIe RC SSPRST# output enable (active-high OE)
  - bit 18: PCIe RC SSPRST# output control

Commit d3d04f6c330a ("clk: Add support for AST2600 SoC") swapped the
output-control (*_O) and output-enable (*_OEN) bit numbers and named the
active-high output-enable bits *_OEN.
drivers/pinctrl/aspeed/pinctrl-aspeed-g6.c already programs SCU040 bit 19
as the PCIERC1 output-enable bit, while
Documentation/devicetree/bindings/pci/aspeed,ast2600-pcie.yaml uses
ASPEED_RESET_PCIE_RC_O for PERST# reset control. With the swapped values,
any DTS referencing ASPEED_RESET_PCIE_RC_O (19) toggles the pinmux
output-enable bit instead of the reset output bit (18), breaking PCIe RC
reset on hardware.

Fix the bit numbers for ASPEED_RESET_PCIE_DEV_O (20) and
ASPEED_RESET_PCIE_RC_O (18), and replace the misnamed *_OEN macros with
active-high ASPEED_RESET_PCIE_DEV_OE (21) and ASPEED_RESET_PCIE_RC_OE
(19).

ABI impact rationale:
- Pre-compiled binary DTBs are unaffected because
  drivers/clk/aspeed/clk-ast2600.c maps numeric reset IDs directly 1:1
  to SCU040 bits without referencing these macros.
- No in-tree DTS or C driver currently references these four macros.
- External or out-of-tree DTS files rebuilding against this header that
  referenced *_O for PERST# previously compiled the wrong hardware bit
  (OE instead of reset output) and are fixed by the corrected numbering.
- The *_OEN names are intentionally removed rather than retained as
  aliases for bits 21/19: aliasing *_OEN to flipped numeric values would
  silently break any out-of-tree DTS that worked around the swapped 2019
  header via *_OEN (20/18), whereas removal forces a loud compile-time
  error so affected consumers are audited.

Tested on real Aspeed AST2600 hardware with PCIe root complex enabled:
verified live DT reset cells (18/20), PCIe RC link up, and downstream
NIC traffic passing with 0 errors.

Fixes: d3d04f6c330a ("clk: Add support for AST2600 SoC")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 include/dt-bindings/clock/ast2600-clock.h | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/include/dt-bindings/clock/ast2600-clock.h b/include/dt-bindings/clock/ast2600-clock.h
index f60fff261130e..262b98a5a869e 100644
--- a/include/dt-bindings/clock/ast2600-clock.h
+++ b/include/dt-bindings/clock/ast2600-clock.h
@@ -118,10 +118,10 @@
 #define ASPEED_RESET_DEV_MCTP		24
 #define ASPEED_RESET_RC_MCTP		23
 #define ASPEED_RESET_JTAG_MASTER	22
-#define ASPEED_RESET_PCIE_DEV_O		21
-#define ASPEED_RESET_PCIE_DEV_OEN	20
-#define ASPEED_RESET_PCIE_RC_O		19
-#define ASPEED_RESET_PCIE_RC_OEN	18
+#define ASPEED_RESET_PCIE_DEV_OE	21
+#define ASPEED_RESET_PCIE_DEV_O		20
+#define ASPEED_RESET_PCIE_RC_OE		19
+#define ASPEED_RESET_PCIE_RC_O		18
 #define ASPEED_RESET_MAC2		12
 #define ASPEED_RESET_MAC1		11
 #define ASPEED_RESET_PCI_DP		5

base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
-- 
2.47.0
