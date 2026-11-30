Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796029686;
	b=FfOLRtvLRF3JYsxuEIhtkbes9Ul/SFdvHNu+pVcd1fjXRX2esfTs13ukNj1eQIzHuMUy
	 08QVF0GzKx0aBsv3LWRAPHNEC/KtaNyy8fEPzmym6EbxtxJ5vjeKI88gfbFX7U4uth47G
	 3SoXPjsjsbF0eeIClHCKf8ctxzDqytam1pk8q4T/vFr3XPPX9QM010RXq7l/tTCbUeGyu
	 CIIYuBpSNNPrNTfrmZNHiUNDVJfDp8WQCjW8QUXPpA2HVhchIrwnBvw4+WIBoTy8+Weso
	 fU7NNOqf1/HYfiJU+ApkTC/jRIgI9HIPPd08ZI8pU/EVcjH6FoLCLHn1dM010ycHy1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tUN9tEvr9LNvWsHTZBdHLwyocFdmdYvLvfST5A1T1yk=;
	b=Jnb2SqwXim33PZRklaNxA8GZKNPz8ngmqfXAVWSpY/rzI0MTljI+VHZe6lyBz5RQhFSd
	 1O8oGxirjFIYNvqKAcgc/8ne5fYDzTZnlUrWzmjbTeCwd3LdV4bySw9iia3xpJQ9pFTfy
	 BibDvhUrrgpT40Luu8QRmso5gl8earyCkRQcihtn7G/w+znonI3/JHOUn5EqGp7asxtZJ
	 WFMacpeLHnIs1QVn/yFS+Sx2Y08g0dF9oSraOor1yQVeULgWtyd2uZhAnSMnrL0tCysoS
	 Sof9MSZycWal2Yu5wtbyaS0Wkw32uhWsaTzz8OYW9BsyNDEQBCFKUmQhxwDSBbEDnmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wkennington.com;
	spf=none smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=c1pt2zov;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54BF2606A32E
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 09:08:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54BF2606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=c1pt2zov
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8c20d68c83fso5806339b3a.0
        for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 01:08:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington-com.20260707.gappssmtp.com; s=20260707; t=1796029684; x=1796634484; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tUN9tEvr9LNvWsHTZBdHLwyocFdmdYvLvfST5A1T1yk=;
        b=c1pt2zov4Zwa13TxHBzNA866p6RJtpkZT88k6ge9a8LQxtZp6UYsYyXGDfsdVJmbrv
         HrtVHaAez3wH+7ta0eGWwHjY9R6mmaiEB2FFwZXIrxuFJ907hya8WRUnrjdn3H0dQQ1p
         lHuhIptDowdF6NvpKRW+/loEB6uXRs+zLOfxjnN6amW4FU2lYHiZYB2ZWN6L8Q7GobsA
         xiynWO0mzyGTZJUfJ2q+pTTR1+ERDpA9Ee0qhUmMFXpd3gU+Lf+dJk/vtCAi3lE2UdjK
         4S8O1nTL62mFj0IFNkRcQp8/z+TTAUsHiN8nimore0llatyc3GLXpok/jfvYO6zgzHpU
         cngg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796029684; x=1796634484;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tUN9tEvr9LNvWsHTZBdHLwyocFdmdYvLvfST5A1T1yk=;
        b=r3ldUiCMBH6rQce2Rnv8q/383AX7XVnMkAoZ2tpasqWecM6Lab6LgIlDB8wyMJYGPc
         XuNiwcLGssXMLwU/OaUwPWgeTu4PSpC4TDSHy5HWuBa2ZA8LOFdFqpG5fqD8G7RQsAic
         uPjItUJ3X0UmaJ0PjoEyUZ+nwXLGm+6idAuRLUF0Zuw0Fj2EMgG1LvqK7UKqB5g8Y/Jj
         MtPFmcKzToE8CC65epm0iDyykX93rpiGqZ65K3/PtDuN4KibCMrDuJtLltdeHUiV2Koh
         NZYv/H3lMyXOmxJbEu83N0HuD4A7nizy2RNVvzb3vKUqHRPb7ETOhBpHc0WF1iUM4LpU
         lfZw==
X-Forwarded-Encrypted: i=1; AL+hErFGrqsPD8ZEGSq5xm+CgozY7pYNnXj2YuCZnMjWc3vOCUL/CGy0npbojT+s/zx0ey9padnZsddvAv0=@vger.kernel.org
X-Gm-Message-State: APuU4Z//jaYC83JHYOIK+uM+6gssZJ86tOVqeG2P6YHV23seW8pKrt4O
	5CQP/MuLj/9/u/X0z7z5d0MnyVR0A/5PXRt8HRiMIuD+/3Eek02/o/hOjRRKnQkYIjk=
X-Gm-Gg: AZFdTZe+2g6CSEy3U0NgQkJuM+123x50wKqxihDYnXS61u403Gju/JNC48didJV09Lz
	ktVbutiEoMqv6an38rak4XcfcK7M+htgzS1QkzUxAZSHcM6t6zH73GAxdCacKMia/dhfnoHTQp0
	qxwMxd5vR+i/aR0iD+8PG0zh7bzxF2GFbiKk3+s2KcVg5SGBU+knG+cbhcitnJ8qTeqfybUGsHp
	Mn3udIy/wUJlY/EIeEDh5KA+mtoAzn9YRn721xgWHTNEsJg3o8/i7uBXjBwQaKp4b8pkX/Flp0k
	B730cI0XJfnsqunCw7HZbb1rwKGTBgAFMJ594qAFEuvu+LrvXsUGMMuuRkMd00TtJslrldsm/uo
	ZpjTAjjqbLw7F4ShDGdBog2G/a655OxexYkiQcwJJ7gpE4FVvO26YgF10PYqqS+ty9NtNKZu5vF
	bvkq9fVMfwmcl4ii9TVsDUyVnQa+0bLLbcrZEU7HMRMFjBGRNEaUtN9dYnM/zTn9IYpQRUClwZn
	2399IiXqhjwwZS9oPupKUA92yuaPmrJtxcW6DslqZjwnWA10JgJhGS+1rpVdhc6ceBUUQxiljbq
	QDw0souNmshHunIyJ8e1CTGamSuO+7ssRYPytiBNNAUBBdhzT/SyrCtJJPX932akEcrdVdmgp3y
	IbtJl4IB+AgZaVQ==
X-Received: by 2002:a05:6a00:929c:b0:8b8:39ac:fed9 with SMTP id d2e1a72fcca58-8c7ddbc8689mr24630678b3a.27.1796029684410;
        Mon, 30 Nov 2026 01:08:04 -0800 (PST)
Received: from wak.c.googlers.com.com (246.21.127.34.bc.googleusercontent.com. [34.127.21.246])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873f11da2sm16825663b3a.55.2026.11.30.01.08.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:08:04 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>
Cc: Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	linux-clk@vger.kernel.org,
	openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	"William A. Kennington III" <william@wkennington.com>
Subject: [PATCH] clk: npcm7xx: Mark the dividers read-only
Date: Mon, 30 Nov 2026 09:08:02 +0000
Message-ID: <20261130090802.714600-1-william@wkennington.com>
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

From: Tomer Maimon <tmaimon77@gmail.com>

The NPCM7xx clock dividers are programmed by the boot firmware. The
driver registers them as ordinary dividers, so a consumer that calls
clk_set_rate() reprograms them.

Register the dividers with CLK_DIVIDER_READ_ONLY, so that the kernel
keeps what the firmware has set up. clk-npcm8xx already registers most
of its dividers this way. The SPI3 divider stays writable.

The one in-tree consumer that sets the rate of these clocks is
spi-npcm-fiu, which asks for the maximum frequency of the flash on each
transfer. FIU0 and FIUX are clocked from the SPI0 and SPIX dividers, so
they now stay at the rate the firmware chose and clk_set_rate() on them
succeeds without changing anything. FIU3 is clocked from the SPI3
divider and is not affected.

Signed-off-by: Tomer Maimon <tmaimon77@gmail.com>
[william@wkennington.com: add the flag in place, rewrite the commit message]
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/clk/clk-npcm7xx.c | 38 +++++++++++++++++++-------------------
 1 file changed, 19 insertions(+), 19 deletions(-)

diff --git a/drivers/clk/clk-npcm7xx.c b/drivers/clk/clk-npcm7xx.c
index 562d2d406d7a..cb206d22e0f7 100644
--- a/drivers/clk/clk-npcm7xx.c
+++ b/drivers/clk/clk-npcm7xx.c
@@ -335,66 +335,66 @@ static const struct npcm7xx_clk_mux_data npcm7xx_muxes[] __initconst = {
 /* configurable dividers: */
 static const struct npcm7xx_clk_div_data npcm7xx_divs[] __initconst = {
 	{NPCM7XX_CLKDIV1, 28, 3, NPCM7XX_CLK_S_ADC,
-	NPCM7XX_CLK_S_TIMER, CLK_DIVIDER_POWER_OF_TWO, 0, NPCM7XX_CLK_ADC},
+	NPCM7XX_CLK_S_TIMER, CLK_DIVIDER_READ_ONLY | CLK_DIVIDER_POWER_OF_TWO, 0, NPCM7XX_CLK_ADC},
 	/*30-28 ADCCKDIV*/
 	{NPCM7XX_CLKDIV1, 26, 2, NPCM7XX_CLK_S_AHB,
-	NPCM7XX_CLK_S_AXI, 0, CLK_IS_CRITICAL, NPCM7XX_CLK_AHB},
+	NPCM7XX_CLK_S_AXI, CLK_DIVIDER_READ_ONLY, CLK_IS_CRITICAL, NPCM7XX_CLK_AHB},
 	/*27-26 CLK4DIV*/
 	{NPCM7XX_CLKDIV1, 21, 5, NPCM7XX_CLK_S_TIMER,
-	NPCM7XX_CLK_S_TIM_MUX, 0, 0, NPCM7XX_CLK_TIMER},
+	NPCM7XX_CLK_S_TIM_MUX, CLK_DIVIDER_READ_ONLY, 0, NPCM7XX_CLK_TIMER},
 	/*25-21 TIMCKDIV*/
 	{NPCM7XX_CLKDIV1, 16, 5, NPCM7XX_CLK_S_UART,
-	NPCM7XX_CLK_S_UART_MUX, 0, 0, NPCM7XX_CLK_UART},
+	NPCM7XX_CLK_S_UART_MUX, CLK_DIVIDER_READ_ONLY, 0, NPCM7XX_CLK_UART},
 	/*20-16 UARTDIV*/
 	{NPCM7XX_CLKDIV1, 11, 5, NPCM7XX_CLK_S_MMC,
-	NPCM7XX_CLK_S_SD_MUX, 0, 0, NPCM7XX_CLK_MMC},
+	NPCM7XX_CLK_S_SD_MUX, CLK_DIVIDER_READ_ONLY, 0, NPCM7XX_CLK_MMC},
 	/*15-11 MMCCKDIV*/
 	{NPCM7XX_CLKDIV1, 6, 5, NPCM7XX_CLK_S_SPI3,
 	NPCM7XX_CLK_S_AHB, 0, 0, NPCM7XX_CLK_SPI3},
 	/*10-6 AHB3CKDIV*/
 	{NPCM7XX_CLKDIV1, 2, 4, NPCM7XX_CLK_S_PCI,
-	NPCM7XX_CLK_S_GFX_MUX, 0, 0, NPCM7XX_CLK_PCI},
+	NPCM7XX_CLK_S_GFX_MUX, CLK_DIVIDER_READ_ONLY, 0, NPCM7XX_CLK_PCI},
 	/*5-2 PCICKDIV*/
 	{NPCM7XX_CLKDIV1, 0, 1, NPCM7XX_CLK_S_AXI,
-	NPCM7XX_CLK_S_CPU_MUX, CLK_DIVIDER_POWER_OF_TWO, CLK_IS_CRITICAL,
+	NPCM7XX_CLK_S_CPU_MUX, CLK_DIVIDER_READ_ONLY | CLK_DIVIDER_POWER_OF_TWO, CLK_IS_CRITICAL,
 	NPCM7XX_CLK_AXI},/*0 CLK2DIV*/
 
 	{NPCM7XX_CLKDIV2, 30, 2, NPCM7XX_CLK_S_APB4,
-	NPCM7XX_CLK_S_AHB, CLK_DIVIDER_POWER_OF_TWO, 0, NPCM7XX_CLK_APB4},
+	NPCM7XX_CLK_S_AHB, CLK_DIVIDER_READ_ONLY | CLK_DIVIDER_POWER_OF_TWO, 0, NPCM7XX_CLK_APB4},
 	/*31-30 APB4CKDIV*/
 	{NPCM7XX_CLKDIV2, 28, 2, NPCM7XX_CLK_S_APB3,
-	NPCM7XX_CLK_S_AHB, CLK_DIVIDER_POWER_OF_TWO, 0, NPCM7XX_CLK_APB3},
+	NPCM7XX_CLK_S_AHB, CLK_DIVIDER_READ_ONLY | CLK_DIVIDER_POWER_OF_TWO, 0, NPCM7XX_CLK_APB3},
 	/*29-28 APB3CKDIV*/
 	{NPCM7XX_CLKDIV2, 26, 2, NPCM7XX_CLK_S_APB2,
-	NPCM7XX_CLK_S_AHB, CLK_DIVIDER_POWER_OF_TWO, 0, NPCM7XX_CLK_APB2},
+	NPCM7XX_CLK_S_AHB, CLK_DIVIDER_READ_ONLY | CLK_DIVIDER_POWER_OF_TWO, 0, NPCM7XX_CLK_APB2},
 	/*27-26 APB2CKDIV*/
 	{NPCM7XX_CLKDIV2, 24, 2, NPCM7XX_CLK_S_APB1,
-	NPCM7XX_CLK_S_AHB, CLK_DIVIDER_POWER_OF_TWO, 0, NPCM7XX_CLK_APB1},
+	NPCM7XX_CLK_S_AHB, CLK_DIVIDER_READ_ONLY | CLK_DIVIDER_POWER_OF_TWO, 0, NPCM7XX_CLK_APB1},
 	/*25-24 APB1CKDIV*/
 	{NPCM7XX_CLKDIV2, 22, 2, NPCM7XX_CLK_S_APB5,
-	NPCM7XX_CLK_S_AHB, CLK_DIVIDER_POWER_OF_TWO, 0, NPCM7XX_CLK_APB5},
+	NPCM7XX_CLK_S_AHB, CLK_DIVIDER_READ_ONLY | CLK_DIVIDER_POWER_OF_TWO, 0, NPCM7XX_CLK_APB5},
 	/*23-22 APB5CKDIV*/
 	{NPCM7XX_CLKDIV2, 16, 5, NPCM7XX_CLK_S_CLKOUT,
-	NPCM7XX_CLK_S_CLKOUT_MUX, 0, 0, NPCM7XX_CLK_CLKOUT},
+	NPCM7XX_CLK_S_CLKOUT_MUX, CLK_DIVIDER_READ_ONLY, 0, NPCM7XX_CLK_CLKOUT},
 	/*20-16 CLKOUTDIV*/
 	{NPCM7XX_CLKDIV2, 13, 3, NPCM7XX_CLK_S_GFX,
-	NPCM7XX_CLK_S_GFX_MUX, 0, 0, NPCM7XX_CLK_GFX},
+	NPCM7XX_CLK_S_GFX_MUX, CLK_DIVIDER_READ_ONLY, 0, NPCM7XX_CLK_GFX},
 	/*15-13 GFXCKDIV*/
 	{NPCM7XX_CLKDIV2, 8, 5, NPCM7XX_CLK_S_USB_BRIDGE,
-	NPCM7XX_CLK_S_SU_MUX, 0, 0, NPCM7XX_CLK_SU},
+	NPCM7XX_CLK_S_SU_MUX, CLK_DIVIDER_READ_ONLY, 0, NPCM7XX_CLK_SU},
 	/*12-8 SUCKDIV*/
 	{NPCM7XX_CLKDIV2, 4, 4, NPCM7XX_CLK_S_USB_HOST,
-	NPCM7XX_CLK_S_SU_MUX, 0, 0, NPCM7XX_CLK_SU48},
+	NPCM7XX_CLK_S_SU_MUX, CLK_DIVIDER_READ_ONLY, 0, NPCM7XX_CLK_SU48},
 	/*7-4 SU48CKDIV*/
 	{NPCM7XX_CLKDIV2, 0, 4, NPCM7XX_CLK_S_SDHC,
-	NPCM7XX_CLK_S_SD_MUX, 0, 0, NPCM7XX_CLK_SDHC}
+	NPCM7XX_CLK_S_SD_MUX, CLK_DIVIDER_READ_ONLY, 0, NPCM7XX_CLK_SDHC}
 	,/*3-0 SD1CKDIV*/
 
 	{NPCM7XX_CLKDIV3, 6, 5, NPCM7XX_CLK_S_SPI0,
-	NPCM7XX_CLK_S_AHB, 0, 0, NPCM7XX_CLK_SPI0},
+	NPCM7XX_CLK_S_AHB, CLK_DIVIDER_READ_ONLY, 0, NPCM7XX_CLK_SPI0},
 	/*10-6 SPI0CKDV*/
 	{NPCM7XX_CLKDIV3, 1, 5, NPCM7XX_CLK_S_SPIX,
-	NPCM7XX_CLK_S_AHB, 0, 0, NPCM7XX_CLK_SPIX},
+	NPCM7XX_CLK_S_AHB, CLK_DIVIDER_READ_ONLY, 0, NPCM7XX_CLK_SPIX},
 	/*5-1 SPIXCKDV*/
 
 };
