Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375645;
	b=unVzMG7gp/ap43eYC8el1Mx1YQA7XYeYBDdcNXIm3GeKDdUwccLshM8QHpBGP6anjjwQ
	 XoXebgCsI5D28kzzO7hnU5dttqHE3AjOYl3YPtlRRJeVv93hOYekKgGIfXydlfxhegqRj
	 aMeI9dos/0nPIcsdSKfkehHWrEIXCaqYAN1JTut59SK3I4PFf0Ke3pgGHmxiIqSlja2/s
	 F2zxPWyRgRx250ieUjuVWigmCRkrGrjtJQeGz/CU+fDz8kwJsmZWAHjyD0cxBaU5vtk1D
	 PgSNr99lzEJOf3hnUJgodcQIH1epPeNNYLQW3CNxMF0rpOSw7hVcmUFY7spCwhaAMlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375645;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=S0H3bACtMkLRgFPlcOi/cMxnTD1/eHJ/sZ+tYZseQRE=;
	b=X6lazoWUnkgcu787ouvdf+DK9uHVjSj1rEerLnGLf4oE0M5vpjSttrdbR5jgOjeScbnL
	 mL655JRGA0OGkjPDNSHhNlgQ2X1Gvr4KuoHupANZFRJL3iqYFQJfBs7vQwarPvLk+4ASl
	 pWGMQpieYSctcUNHfmiN2yOLDlFGLgSedw3Qn0NrRDXO8onTmAyFn1cCfbYfz7CqcFIxM
	 HfTqjruXVtFSiVLKp6ZEGk2Qzusi0dzFzllWs2ZguOXQpi2Ie24AILTvmmqVl2dHReXCO
	 dvqrkSrjYMZuY5lND5bbZDNv70jNDHmGP++OKtZ/Gc4HEFpSDgdY7Q9TRMEWTf9G4AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E51BF606A33F
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 23:00:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E51BF606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so9123315e9.0
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 15:00:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375643; x=1797980443;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S0H3bACtMkLRgFPlcOi/cMxnTD1/eHJ/sZ+tYZseQRE=;
        b=ursw6A5Bl5ZYARVsuBP8fUNIR4VMIiL3Ma1Zq/68k2iAJbj1RYnoyfX/fEoK7pPoS/
         0lkvQHQDQNo9sS41m4oNX93aRqLbacaN1Zbiit4Qf+UlOpUmcPuXuNOSS163INltfvIt
         jjI0dX6mO/R5z+WaEBc9rqaCwW14JYBtQX6kRzQNef+fOWYUzXSVVeXUhZJXz6qf4IYw
         qfQ6/MRwCJDBHQ45/qai5J3pmIwyKDPuFKc3+wLejnR6lDyFCWeuTh0hkDBzzI25ip1B
         i6lh4uh3C47JSYPW6SM+kS4eHj4HwCNRwaPQLSG667K5fWfCDI8nZ0Vh7XPXy6IvO+Ji
         4uxQ==
X-Forwarded-Encrypted: i=1; AL+hErEgH73heaT8SeQAq9j6tNQ49E7mG6CoROsS/iG4e7YzHKh942mPMMqXhst29w/01aIYpyNMRfqnJ0I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfdMEOu8Wj0QjEkgrvHW4bDOVKz1KPV6aK150BbfBaapNqSWoy
	O/3H/2PqWufvVCKWhwrnlZoYdyjBg+fyaV8HyyNLEP9CkvMk5jTYLuhe
X-Gm-Gg: AZFdTZcVNcXxgXNgfUoMM3aU+DIDcusNKk9pJVQM6Qj5/pjoxMemXxy4hOvrgpKuLpm
	x8jUcGtMRJouR/Q7rCgbHLp2v2wXzaikVmNwHdRDd2ebuVZ5eHOHsNL84kHFE72llX4hjmferoR
	2Jxt8qXbtzi8SaeTyUMpSHp4o7n2mvTktXMT2OXLku4kGYQ7BBc2/yxLvgOxUty6naea9rGnndv
	iauKbPmi2MSmlQHWUgdsBiSxtIw0XHIT/E2g0DZ3DJ964u0BQe0g5+DCML6Is8T8C5/7zfI8luw
	h2Pf3Zl1ByaWeY9L0TnSyll60x4U0ebOt8bsMBDuYjl6Ahgav23eA6Yl46vdYx5+3RDHHtaMKlD
	pCC/SKkF79EryZhxkZzVClmor4Cho8frt6yymxHGClHNTWt6EiKZrEKsULLAxvD8+lMTMQCIHBq
	dueVfY1+CpWAUBQGnGWldsjL9XH1lIWBItrNGjqWKRKeBQIkumadgq9JySiB088wGYMZY3didpB
	EKNRkn4Vk04axwn9Iv5G3e9YoQ1N7F4v7NUQzzul6UC4JC13EhgvCFOgV9qp5/hPI6JjS0H2Jhv
	iefbN/89eGiJkSnvc3hm80jKUg0VwBR+8PRR8YFL7UAoaagsDe8h5dRD+9CiMwEJHXu0gck4Mmd
	ifQ+JsjMGXkEuMVtCx+rns50J
X-Received: by 2002:a05:600c:c4a7:b0:4bb:6c71:b269 with SMTP id 5b1f17b1804b1-4bd936d1796mr8378385e9.28.1797375643299;
        Tue, 15 Dec 2026 15:00:43 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm8638465e9.4.2026.12.15.15.00.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:00:42 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Yue Wang <yue.wang@Amlogic.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Igor Velkov <iav@iav.lv>,
	linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org
Subject: [PATCH 1/7] clk: meson: t7: keep the memory controller APB clock running
Date: Tue, 15 Dec 2026 23:00:31 +0000
Message-ID: <20261215230037.460215-2-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215230037.460215-1-tanure@linux.com>
References: <20261215230037.460215-1-tanure@linux.com>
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

The secure firmware accesses the memory controller registers through
this clock, for example when it opens a DMA window for PCIe.

No Linux driver claims the clock, so it is switched off at the end of
boot. The next firmware call that touches the memory controller then
hangs the whole board.

Make the gate read-only, as the S7 driver already does.

Fixes: fab4d651b592 ("clk: meson: t7: add t7 clock peripherals controller driver")
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/clk/meson/t7-peripherals.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/meson/t7-peripherals.c b/drivers/clk/meson/t7-peripherals.c
index 2f429ea86796..eccda4e188f8 100644
--- a/drivers/clk/meson/t7-peripherals.c
+++ b/drivers/clk/meson/t7-peripherals.c
@@ -934,6 +934,9 @@ static const struct clk_parent_data t7_sys_pclk_parents = { .fw_name = "sys" };
 #define T7_SYS_PCLK(_name, _reg, _bit, _flags) \
 	MESON_PCLK(t7_##_name, _reg, _bit, &t7_sys_pclk_parents, _flags)
 
+#define T7_SYS_PCLK_RO(_name, _reg, _bit) \
+	MESON_PCLK_RO(t7_##_name, _reg, _bit, &t7_sys_pclk_parents, 0)
+
 static T7_SYS_PCLK(sys_ddr,		SYS_CLK_EN0_REG0, 0,	0);
 static T7_SYS_PCLK(sys_dos,		SYS_CLK_EN0_REG0, 1,	0);
 static T7_SYS_PCLK(sys_mipi_dsi_a,	SYS_CLK_EN0_REG0, 2,	0);
@@ -995,7 +998,7 @@ static T7_SYS_PCLK(sys_i2c_m_f,		SYS_CLK_EN0_REG2, 3,	0);
 static T7_SYS_PCLK(sys_hdmitx_apb,	SYS_CLK_EN0_REG2, 4,	0);
 static T7_SYS_PCLK(sys_i2c_s_a,		SYS_CLK_EN0_REG2, 5,	0);
 static T7_SYS_PCLK(sys_hdmirx_pclk,	SYS_CLK_EN0_REG2, 8,	0);
-static T7_SYS_PCLK(sys_mmc_apb,		SYS_CLK_EN0_REG2, 11,	0);
+static T7_SYS_PCLK_RO(sys_mmc_apb,	SYS_CLK_EN0_REG2, 11);
 static T7_SYS_PCLK(sys_mipi_isp_pclk,	SYS_CLK_EN0_REG2, 17,	0);
 static T7_SYS_PCLK(sys_rsa,		SYS_CLK_EN0_REG2, 18,	0);
 static T7_SYS_PCLK(sys_pclk_sys_apb,	SYS_CLK_EN0_REG2, 19,	0);
-- 
2.56.1

