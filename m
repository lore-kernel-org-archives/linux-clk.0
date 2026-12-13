Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161120;
	b=Nc2/QqmX9LJqutFbWLlMME/FNbjXbngBBpBbEKLnpm1pqMG4I7IEBFi4Bul3WbCtwMpo
	 HwdAmKAvge+vjCRzuzdqop4+wO6zY3UQ0HCKjmIzyZn0R6Ja1SEGJx2Yuxwosoba3H9oE
	 kVOJjpNKMiA/mme01V0dfWpi2pv1USWoDo7TLT3sVCBiNgg5H5U8HYGZsMDQuFKGuFhCF
	 n28L1aout/7L5dUDbOPnGNf7kuL4s3QAsr8ZMyQ0n/wazTWIornYjy0GNP3SBJNdz6JZy
	 i1J8U0T5IOKARcksADk+DbPy+5df/zbDK0NjTfHOEegTtqHvU0MGJt9kuBsPtMWv6dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161120;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QejjYcu5OHLFF9Kd3g5XtIaMErZGUBVF7h/gqY0ikCE=;
	b=Lz0EC7jTeULH7YPUdhON/GBfN1vnWjcs7RQF0/P3080AwZoq97z85v3D3H0a2PP/+WjP
	 TnCKpWQ7PNJ+51tfHTfK9DTHHRu3UI7JjaDcDD0Svy4TnAOCrFqVJ6BTzbc71X97NztJs
	 6OaYwR/15mw4E+MZMLmDQ3ZvBuv9jGVlBrmyYAFRVkyG5fAHAjaynxuJe+pXOMZ7TTfUQ
	 HVk1gaZ5FAxoPlEip9qHEqF95lHjisMCWyuEDqs9lU+rfUp1IFeRUxZUtmPr4UufScjHl
	 2vwPUfE4Gd9IiSlBh5iSVjGzLPZD9f6GYcsgMkiZaD5XNnuCpTnjKUW2wDYlwOZ1Cyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90F4360A380F
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 11:25:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90F4360A380F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a42b34e930so1697356f8f.2
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 03:25:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161119; x=1797765919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QejjYcu5OHLFF9Kd3g5XtIaMErZGUBVF7h/gqY0ikCE=;
        b=iEK4jkLqD9oOUREYtCzgGNbwRjEujIAvNpfXpaU5WAVs4pNK3Bhhcw1qeaXGvW9sFF
         y9evDYlaEHth5FkDCksuA40TDyI+a3epJpYeXyBbzRumu7kpWWFfRR748d6i4Mr9KUB/
         XN02pwEFi3GmVvwkF0/6oeyIN1M1VfPWi8fz4UxS3srOJK3zFdGcOO6aP50L4Wa4dtE6
         2lv3O0aDrt1pAj497XJR8VeCRfH4K/lS/jPrPLDPcKJr2y8Qi+ng3kaDabAjcKPbtSak
         wAdBJJhbotChMkK3eybb8hLd5+a1C2+wlSNDE5pPNIGJ28XCKVnPBnUEKBx+TuVeaCc+
         8bIQ==
X-Forwarded-Encrypted: i=1; AL+hErFVeetr3pH4Mj5HqHIwNRn1U074so/sRlqxE+vNFs9Ygti7WanaIgKqlI3TvVcxtHXgyDHdAAWMFMo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGY0bdnow51ZsxMOsrboVAymyU7egvSiR37sZs1bmsUGzZwFT2K
	iTgDg5KzBlolo2bOCp/GR0E4nQKB0e5bRUHwvM8OgSz7/HBd3UekaqQd
X-Gm-Gg: AZFdTZcWRNpqxNDOCTvktCeKuKR3+pyn+imibu63b+Srh/7UfMsOFGAwaZyg3/B3hlL
	9VWxS/FMfKemyHnpVKIO2zZ6xCNr2XdEdTkMWU1DV91MHLCsX8i35rgo5+JrXqCvAZ9h+Yov9JA
	stVfcGsWveRTTOYGUkh2sZnSnrixxYFCCrzNFxVFOBHu9MrxY3Atl38L4QGw7Pec/GNEEK77Opl
	sefjpdrhtx+xrrgTYzGTCuFz42HUSEPUiGlJdoxTBwt0GfycHLm2D9++NgOJb8K1snBCfuJDpB1
	oq4bKQH84G4IC795F8UrPqjPelzsEOgrBdaRTBjOD2BJrrHtbBw9t47eZQ6zWIrXw7pNkPJXmJP
	IMN1o/H+CPubOjY/19xeDGpzmJ2a2vOzOiv3lCYhvsBaj29WHHD5QJ1TilSrig/82YKYjbmT27a
	9p7J7SlNe+ByVuNJ0zKkw49pRfov3uiP9IBVi8jsIpL5uWHY+X6MSLOEHs/zSATvlUhh9Aavyyx
	5yVRel78wpdTQVmQUIsHiDKIUeoCi2gAvVQDJ0/fMOCGlkq8QGSEbFYZZwd4BCv5boLJgiI9kXC
	gPj8RDPHuCy7UgTAe67gX7cF/WO73g/6KH04P4FOZ/4YvsOvKiZ6ZE3jg1w2BjhU1ulVxl+BlyL
	eLIXiMR0XyWN3fOOyCi6at0Qz
X-Received: by 2002:a05:6000:2506:b0:48d:ff71:dd87 with SMTP id ffacd0b85a97d-4e4e54927a9mr7485079f8f.17.1797161118869;
        Sun, 13 Dec 2026 03:25:18 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:18 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 09/10] clk: meson: t7: add a rate table to the PCIe PLL
Date: Sun, 13 Dec 2026 11:25:08 +0000
Message-ID: <20261213112510.961141-10-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213112510.961141-1-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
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

The PCIe PLL of the Amlogic T7 has no list of the rates it supports,
so every request to set its rate, or the rate of a clock below it,
fails. A device tree that asks for the 100MHz PCIe reference clock
with assigned-clock-rates gets an error in the boot log when the
bootloader left the PLL at another rate. When the PLL is off at boot,
the request is ignored without a message.

The PLL runs at a single setting, written when it is enabled.
Describe that setting, as the G12A PCIe PLL does.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/clk/meson/t7-pll.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/clk/meson/t7-pll.c b/drivers/clk/meson/t7-pll.c
index 0a622f45fa36..029bde5d13ee 100644
--- a/drivers/clk/meson/t7-pll.c
+++ b/drivers/clk/meson/t7-pll.c
@@ -312,6 +312,12 @@ static const struct reg_sequence t7_pcie_pll_init_regs[] = {
 	{ .reg = PCIEPLL_CTRL2,	.def = 0x00001000 }
 };
 
+/* Keep a single entry table for recalc/round_rate() ops */
+static const struct pll_params_table t7_pcie_pll_table[] = {
+	PLL_PARAMS(200, 1),
+	{0, 0},
+};
+
 static struct clk_regmap t7_pcie_pll_dco = {
 	.data = &(struct meson_clk_pll_data){
 		.en = {
@@ -339,6 +345,7 @@ static struct clk_regmap t7_pcie_pll_dco = {
 			.shift   = 29,
 			.width   = 1,
 		},
+		.table = t7_pcie_pll_table,
 		.init_regs = t7_pcie_pll_init_regs,
 		.init_count = ARRAY_SIZE(t7_pcie_pll_init_regs),
 	},
-- 
2.56.1

