Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676146;
	b=lReph9zjfe1TAtOpP6o34FyJUST3Ft3N9FsydmAhLJ3IXSiaKQvg43uHy/kFPX2m6LSf
	 HP+VP8ffc3fJWIs8UwlFcdFGXw1Z8op/QnYtpurDG91Xjhubas8mLXe2Z12Y3IFvLqCQe
	 UEC+WigIN2s0uSDuYMw9UDUxvlbVyHkanmLNXf0GHTP5Z6393CY9kuN/yxY8rx7gmEME1
	 AscpSYdQH2YnYVapSh7EUvuYurHuyVBiBCSQq+INYMaAUMWOX5UP9sDxIami5gZnfoYJi
	 OxthMVIOWY9ozLNoneIfZu/FiY0lGL1PxZ8NMctGR9QtfgWV38FTw6IUYofMtxSZ7OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LnbbGN6Rzsvq72Abuvfq2ahyRlP6ggz0K+TE+MxVe3o=;
	b=No/q5VSVcH13NCBb413u3DhS1+sMpIfrhZuVE53O8hjxrF9pSKc3WV/BJhlQXK7qAo+t
	 VGA2v4xsIjCFIDZKrr3PXwi1ma1fDwCgchonDyzdo8xl03IX9HDVpqaokczh21AtBrEG7
	 p5v5+RDFYQSbKwdhY/TPAoALKDM4eSy+DoVy75Kl5YWFem5M3ntZ0uq8+NyOeI78nQhd2
	 2bI54Y3xetJ/JsbAN0N/frhHRpzQcsKz11+0A/tPA6taqOfEhGKG+LtdLL9aBel6pJD/K
	 /jdzGI6whin+Mg/LdOn4B9NbyfyZGiPG0HDoWPu8usB9rCo/xHDxDf1vhsHVjxtG/6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K6sMNors;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9C1260A2610
	for <linux-clk@vger.kernel.org>; Mon,  7 Dec 2026 20:42:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9C1260A2610
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K6sMNors
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f0213202fdso468175ad.3
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 12:42:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796676139; x=1797280939; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LnbbGN6Rzsvq72Abuvfq2ahyRlP6ggz0K+TE+MxVe3o=;
        b=K6sMNors8eW74wU4mJY0RCzaJnDtes0PoxbR41gBlmDvFpK/yGzjUbNYqoKugjFfkV
         1kjmZaRsVF25r7gxCR6utLDhm7ba2U52zrb0rvX8OzdBzbXbXQhePJ2kqd8bKYxumITI
         9AZYW+JOwpjhudYz4DKi7T4V0tUETiCbI+Anf/dss3R60pzoA0sjqHs+dyw8Ou4EOdSw
         NJfUUn+/jDCxi105Gfw9UhrS5z+GliuQ6bnJDn6mr+k8AbgNnU9wwL0VsIA9k5PoDQwz
         jRi5OlaWxcCwdkmp5k4T2ZGOIPlzTsThawGy7OZLdRS/OMRdqADZbDDKLhbN1KqJYQpT
         Luqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796676139; x=1797280939;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LnbbGN6Rzsvq72Abuvfq2ahyRlP6ggz0K+TE+MxVe3o=;
        b=WLQbR9X4EtXi5lgE3J5I5tgGZtyqOMBUaJjxISVnw9LnhFCUDAniQ1/5qSealwMfeh
         jiAqzEqA2SwlBfs4FnHQRSnRjrA9X2C7G067g2uDRgaUQA9QaNLuM9wkmZ4GayJ+EMhT
         j2zbaDaztgtiRP7sT7/gdq0d6+3FxbhbbbjvkVJqWn9D0ODGsnVMYd06lPYBXTPtNWlU
         kEcplZGkSZl+/ahNPoo4JKuz/THLrhubosvFK4AhcPZRU2sVxjI3koNmLnAYsunigvmO
         WDSvLsDyXS6PnECSUUu+dCt147ozmH4J5idD9cJhaE7bNWvjnwiZefKSAWXf60pqwX9/
         vSGA==
X-Forwarded-Encrypted: i=1; AL+hErHfOpUwBzAmvPHwPI76mzGUMUqYc+W8rBLDwrYxHT71/FtWWJIYiyJ5l8GdrNkpqXLRtgxYhxV/8js=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4+zpNvnyi5A2r8CBcHLTvKBgfd5FuThBie8RvJmP/Zwz+tVL2
	UuwopJpK081AtX0XTGUtvz0kj0Pw1gIZXTWQJCX0yXkM4nQHw5F/taZ7
X-Gm-Gg: AZFdTZcz5uqKlDiGZYn4hr3yiEj8Wl+12G8so9X2trPI45VTxOHyMrnA90vW7pGG+1w
	/r7F50hcCpZ4Iyam1/ydQgEBa4R5AzxDYGNFX5Ky48qxmO4NAn/uMxZExLUX/EgMPsrLSn/lWdA
	QLeHIYC4EQrZLOZJHtmU0+T+wO6YIA77akazLaf9KV3/PUy90eo8YCsUN3V3KcSiK4V2ZPR9VZZ
	tEv80zJIGFo6EzDcOTBRIwmnLz10izBj6juoZiPgt0HoJZHm5JV3a+WNUbKLGPtQTTHQCsk0VJR
	WKmHdyQyuQCjDnig5Mes01aEiKQTU/eTvh0AvVtCRUCjig05yyDQShzF0KDf5tGEt+ldUXmqkUA
	3OKpdxuKaFHb0TEZwOXvxaHlKJRIRXtbTWMtWSayq/bcRcmFLouRsaEOx2+uFdv616tSsvlLglb
	N9tdOdOWTt/Cshmi0L1PD/ocxWRSdF7YjvtHuesx+Tb0XOt4y+CcxqqKR8puDM1cvJvSpO+8vsB
	85wG7yorilQIHa9KaQjBaiNtjqrps/bFqeQlZm5G5+mrRIVXJeXZCBNrcGyrFmOnW/X6YPCdnzg
	lXQ1SBMoF2frc6Xh1Zw0ZEHIBxdLMr3xyGxqX75ald0nUT3TPQO341DxWTUF3UUncdp7BzSYqoE
	LnReEFHIagCpPkUKoH4uHXh6H18UugTXpEsAVyIefvsj9Xw/9HVVOmf3OOHjb3mRY4N0OyRS4aV
	FHAg==
X-Received: by 2002:a17:903:2cd:b0:2f0:429a:e3a8 with SMTP id d9443c01a7336-2f1ba20a1cfmr106324055ad.47.1796676139246;
        Mon, 07 Dec 2026 12:42:19 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791b095sm56224865ad.29.2026.12.07.12.42.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:42:18 -0800 (PST)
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
Subject: [PATCH v5 5/7] dt-bindings: clock: ath79: add the UART1 and PCIe PLL clocks
Date: Mon,  7 Dec 2026 12:42:05 -0800
Message-ID: <20261207204207.55818-6-rosenp@gmail.com>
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

Add IDs for two more clocks:

The second, high speed UART of AR934x, which is compatible with the
qca,ar9330-uart one, can run from a 100 MHz clock instead of the
reference clock.

AR724x, AR934x, QCA953x, QCA955x and QCA956x have a PCIe PLL, which the
PCIe host controller nodes need to reference.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 include/dt-bindings/clock/ath79-clk.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/include/dt-bindings/clock/ath79-clk.h b/include/dt-bindings/clock/ath79-clk.h
index 27e31452544d..57d966ae9722 100644
--- a/include/dt-bindings/clock/ath79-clk.h
+++ b/include/dt-bindings/clock/ath79-clk.h
@@ -11,5 +11,7 @@
 #define ATH79_CLK_AHB		2
 #define ATH79_CLK_REF		3
 #define ATH79_CLK_MDIO		4
+#define ATH79_CLK_UART1		5
+#define ATH79_CLK_PCIE		6
 
 #endif /* __DT_BINDINGS_ATH79_CLK_H */
-- 
2.56.1

