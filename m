Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676141;
	b=lse83HyXOZrl74wGct769iPz+MVPBGjfD5cKjXdAkLKkTX0ZBroxfGCOReYOkisPa0vQ
	 HUh3VvHzhSyN15ENPiU8Yy6wc60RJo/cnlwokpXHv8StyZgs5Qg/3F/xCfHhmPLc8XMWH
	 a3C6wqdRzAj95/dBTBf3jdKleHuKWA44HDkgfGSyS7YeK+Hy8i9yaFTdjEHJq05DSmWwJ
	 XOem1AnxHnqGyjB7Ef5btMzXssGcgxP0tF3e/GeNUodXQsFzn9Qe2jIh17L2z8xKdIYFw
	 8RhkyIXOYyTakFI/fXmwZp6Iq1lCPXF68T+BjxEWD/DkMiqbALrbH3sHuf2gHVMmsow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bgx4FKjD1Rt+bfjnf1XqzPZgD7Xmw+UnXrYQdnahqxc=;
	b=GpfvfJkSzEY9hXpSi193xCXBmBXy3oub75PFfhNX8Eevfbjbyu5v/Xc5f3LQDRXXCuaP
	 GasYfNtH5eGAQuZuRQv91wUmTNVRNMLEeuE3QjsBXy6zMmwGfLdO4sc5LnpZRq5vWg4HJ
	 CqlhSHmg5i1PjGpx8pqTziFQ7dJJDH6CtA6qSrjhy18pAkoUe1ErI9WgT5rv3SKnwJedN
	 O/74szWUSle3RbdPxAKext/0aWiphLQzP8yzc3MpO8VNmFmbf5Hamwko7S6KxO43XzJbD
	 uZuiDxINUF5ITSzGhGuFetyjIWpOHx6g5DRXKlJQTpZD0JL+8GSzwbrAmlzf7xRuF0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NTaxkCVL;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64BD6606A6A0
	for <linux-clk@vger.kernel.org>; Mon,  7 Dec 2026 20:42:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64BD6606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NTaxkCVL
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f0481b35c9so25972745ad.0
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 12:42:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796676134; x=1797280934; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bgx4FKjD1Rt+bfjnf1XqzPZgD7Xmw+UnXrYQdnahqxc=;
        b=NTaxkCVLrzadKEUWISss48ZVFpKs7TPxlP+R/XlsmEu22UIXkKIWETQm/GdzWw9YQy
         vVXPoE9+LMHSNiNhKQJRn8qhXdWuCBYN2M9i3bV5DZ0bLcwkwqy8P7u4nff6tB7KxdoF
         sEPN33dxZhg35Doao0aoOUTdWlkZPb2IGZprAlvEE7YC8gWr5MC0Hw4r6sLGQZ3dNWSG
         Dkdr2bdDYViPHzxN0bDWWQ7cSQlpP9WJ3ALUEWJgoR/7qGUDyYiDpSKYwa1li6nIVNwZ
         QYc40TCHVGDvKPhytWa+VXiCV4ZHw7WhS8NhlKLyXV7RiI7BA/yvgZHJb9FuedzbgxNU
         ZvoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796676134; x=1797280934;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bgx4FKjD1Rt+bfjnf1XqzPZgD7Xmw+UnXrYQdnahqxc=;
        b=ak748DHutu2zhOgCvv9y3OK5T7/qToj+V6u76imuiMyIYjGYdiSk5Y4HSchZqWbRu/
         oCamXUfIrjjmrqqHCfrkYKx+6UN7vyyhtfMCHKEHQFbgdI4Vxjwr+RILGQ7GnlJZC5kb
         X/b7xlbLs37NiMH+mldkYfWHSmbSefNgKsoL8DUC35YikP2oTHUczzv+/jYCnsm7SCPt
         RumU2hW4aPgH3+ZWU0oMtgRqX/0x8sfrgKNNYie8s6qfyeE2Fi3IlJWfnh6J1wCs3Tip
         gfhHSZqjEv8q6ZGzy5mHl6Bx9F+I/py7YjkUTZQgZTebIMr6P1r6RmgCds6w15hN/lWB
         FXEw==
X-Forwarded-Encrypted: i=1; AL+hErEcHWtbgZHYPb6Pmxt0jNbj7ZmxCIbPjwsdTfBOMPCiM21ofCqInlw6NPkfCHWpoHFVtu021CkC41I=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMouRGHcYG1ZxUER4hzmUicpX7Vpirm+gZjG/nxthERlItm8Gs
	ffPFFs0Fl/ij3O2NViQ0XH7eoPYyrc3BKwo0Aa3NH8CWxnvXxlWWPV53
X-Gm-Gg: AZFdTZe0hMo98WCtTOe+lUY92mjUTt5zduKwm368zC5EyCwVGxcLN+ylaiafHUrcwcF
	LtGFku79rjql1e9vUI+2VrKl7NvvI9FYByPZs3b1Ik1Y92ADVeuQcvIVSR5xE+HZMh8s3kY0dGF
	VnLts76nMsYCXpqv+y/oZGEqBEowMPguVB8mv66HsGTyfFrbJ80UnycU5cgdt9hhZiXivXdr80T
	32KJgXacy/tuSZPbDLhSIQYVuxAQNPZnlDBfwAQJejAlVEpt01BPlBM17n7WenLsF8FwfpLFArk
	2Day2Lkockw9aq57h9z4JWVagEefRNk+GiHg8UHZu7Gw7WqOtXmvolT3vPeGVtxSLAlD2JFppmT
	2i3d3jY1zpRnEC+2hBj9QrYpL7KP1DfHXYiYzZQzA6Jgn12U8n8dUpyAuPBUsBxea/120ZX4ry+
	4NTKi6pTduzVwpZsAWR5/3ZQntW9bNV9WG4KThSYTB68ds38yzyQRGUhbUFEf1SntDDznttoxgk
	qSzFXsh2Iol+9NdW39W/aTHKQo5wDMKeOxGHtGxww/fvglFJNho4RKOqxE3jsBPxkYTMdxzUzJS
	Cdr0NCwwvJVUOubP21ksqWpTan7tT1+sXUbKv/WaFSlSo3scxMETKxDS49B1iy0dI6HXT8PqkL/
	129tVQTYyWE5y4xx0kUBRnenmh5JOz2SJNie6XbUf1WxbsI5g+oDEG/dsrnkPtoHpj5laR+zi1P
	IBlA==
X-Received: by 2002:a17:902:f706:b0:2f0:4f8a:c166 with SMTP id d9443c01a7336-2f1ba181c8emr100612935ad.56.1796676133378;
        Mon, 07 Dec 2026 12:42:13 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791b095sm56224865ad.29.2026.12.07.12.42.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:42:12 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Alban Bedel <albeu@free.fr>,
	Antony Pavlov <antonynpavlov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-mips@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH v5 1/7] MIPS: ath79: apply the QCA956x timer workaround in setup
Date: Mon,  7 Dec 2026 12:42:01 -0800
Message-ID: <20261207204207.55818-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207204207.55818-1-rosenp@gmail.com>
References: <20261207204207.55818-1-rosenp@gmail.com>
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

qca956x_clocks_init() enables the MIPS timer interrupt in the misc
interrupt controller, which QCA956x needs before the clocks are set
up, or there are no jiffies. That has nothing to do with the clocks,
and it ties the clock code to ath79_reset_base.

Do it in plat_time_init() right before of_clk_init() instead, which
runs the clock setup. The order is the same. TP9343 boards use the
QCA956x PLL and took this path too, so check for both.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 arch/mips/ath79/clock.c | 10 ----------
 arch/mips/ath79/setup.c | 13 +++++++++++++
 2 files changed, 13 insertions(+), 10 deletions(-)

diff --git a/arch/mips/ath79/clock.c b/arch/mips/ath79/clock.c
index 1ae8b21ef04d..dfea050bfa6a 100644
--- a/arch/mips/ath79/clock.c
+++ b/arch/mips/ath79/clock.c
@@ -538,16 +538,6 @@ static void __init qca956x_clocks_init(void __iomem *pll_base)
 	u32 cpu_pll, ddr_pll;
 	u32 bootstrap;
 
-	/*
-	 * QCA956x timer init workaround has to be applied right before setting
-	 * up the clock. Else, there will be no jiffies
-	 */
-	u32 misc;
-
-	misc = ath79_reset_rr(AR71XX_RESET_REG_MISC_INT_ENABLE);
-	misc |= MISC_INT_MIPS_SI_TIMERINT_MASK;
-	ath79_reset_wr(AR71XX_RESET_REG_MISC_INT_ENABLE, misc);
-
 	bootstrap = ath79_reset_rr(QCA956X_RESET_REG_BOOTSTRAP);
 	if (bootstrap &	QCA956X_BOOTSTRAP_REF_CLK_40)
 		ref_rate = 40 * 1000 * 1000;
diff --git a/arch/mips/ath79/setup.c b/arch/mips/ath79/setup.c
index 4e18cdcf65a0..d9e1cc77ad04 100644
--- a/arch/mips/ath79/setup.c
+++ b/arch/mips/ath79/setup.c
@@ -241,6 +241,19 @@ void __init plat_time_init(void)
 	struct clk *clk;
 	unsigned long cpu_clk_rate;
 
+	/*
+	 * QCA956x needs the MIPS timer interrupt enabled in the misc
+	 * interrupt controller before the clocks are set up, or there are
+	 * no jiffies.
+	 */
+	if (soc_is_qca956x() || soc_is_tp9343()) {
+		u32 misc;
+
+		misc = ath79_reset_rr(AR71XX_RESET_REG_MISC_INT_ENABLE);
+		misc |= MISC_INT_MIPS_SI_TIMERINT_MASK;
+		ath79_reset_wr(AR71XX_RESET_REG_MISC_INT_ENABLE, misc);
+	}
+
 	of_clk_init(NULL);
 
 	np = of_get_cpu_node(0, NULL);
-- 
2.56.1

