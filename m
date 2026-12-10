Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933842;
	b=euUC5GlVTPRgHDLsNFfgyZuuuzunhL9YvcMgXqZAAiJzBCyWbl9pDted+TW5Jhxj4P0X
	 V7gvYzpxewDdR2irbdJD9wY2npnqPyfGrvDn9E1d5ORKzHOnVFFqDQPaNRFRu8DgYyH0v
	 vv6W4AnoTjjx/Nbcr54/9KbgH8cZYegIcehBoe5wEEobKcnsLyIkV+SmNT7u7qLBAze8j
	 vIchwJi79uEvpAf3BFdoIwM9vUnxatTA2EWaw5+F2LGNZerBz9N2lYPH4eesnj+gsqLKw
	 SD1sANZ3fgxw2rORqdyD479SkY9nCySV8uOs0El59rxrPmN0qTNRIvCJqGU+n5rd54w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sS8xPUczV4+FMDxOy+FHgx4wadDCkbOB4fdq2ZplWK4=;
	b=apYjuYpz8uhST8G41SpQzPPxrso8059IPsvgacMM8vFX5lDHNh7pHWJHUnS4QyYAX8yw
	 A8IPZYjzKCbteQwRmyaLhVAR9JmUghTanSX8xGZntRe6nICqudM/j2bQCR9JapxlNw9l4
	 5owwhJdwHrqJ8oqXkLrUd9MhjT0lrpYfiIjIDfgWkgbmwO15afs+PnrfBEBCrNBt9COIp
	 CRoCHv3uGMss3D1zu0RZNoPgGeBAldRkHBXlUwCe6IU5KUyDd+DywWstKCxdevFB4sePx
	 +OrHqVbg7suD13+GLkON4KtZKi5ZhUMz8rIsWqH03r3VP0a6FwN6DA48WE4p4GpID5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s4PfCMer;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6356F606A681
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 20:17:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6356F606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s4PfCMer
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5df1f13so291956c88.0
        for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 12:17:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933841; x=1797538641; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sS8xPUczV4+FMDxOy+FHgx4wadDCkbOB4fdq2ZplWK4=;
        b=s4PfCMerKgRL7JnW0REndorcQx5QMAADWivophIOiUSR2Y6sP8XSXJXYVlJARbSMH/
         5xtdtW1aCAFNzTU6H9FPCeLKKUBXjTQRm8WD4BcbyVZ6GxlykfjxnSLfnqu8Yq1NFmdK
         E5exlGBvoK9n8+nIQubVIfDAH2/xPjazqu2Awo0KBfvuxK15KPOh4hjlfSOINrjpnE1m
         AJf+dNRQBLT2SF8qxbFQ0w8k4AJBLUsxhxJSHEM5ALIh1Yom6enHHc9kMilyUoxRmcKq
         +xOFYU3v3DxcBKV/hfjErtJFiUXB7wSws6VHtAf21NlQNNHZbySNtPemZlqWxyyjxXym
         C8RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933841; x=1797538641;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sS8xPUczV4+FMDxOy+FHgx4wadDCkbOB4fdq2ZplWK4=;
        b=bNZwRLLFC6pPztTHBU+MYcwXKjC3TUtyxS8RCTkRur35+oR+YpBxyQghILM0tOjmiG
         XrAKbAcMl5owbEEHPgdSRoDmIAwCv3no7xN64fgor4NC5wTPLPO3p7EiXJBTsZLP4lYr
         m0PVLoyvNm1oZ5vIEvIwepXb88GlP8p2i05rlBZBvwEGt/ifA+3mjMl2VzHGQyczLHMw
         08e5ztgcQFUfTwDSERPcfTe/CxO5stSVkv2Lupe4DEgxAqsKlwWMLbY5pAScCTtXFjKC
         6rvvi+yMoOS7rno7jD4C4iFsn2a5FSR3GqXqijTra1T4dTt9TFOOgloivIG2QIf7zVuY
         Ri8g==
X-Forwarded-Encrypted: i=1; AL+hErGT+TxGRjUTWQqBp2mGu32k6zgU9QCkD8dxy9C/3RG9UEPlVkuVJdYDfxqO1pd4HSXNaIyNn4qdHAA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ohLQxZ1lIOcOuNha/gjfHFD79e5dQDH1trEGg9ViUO3hHpeM9
	kv7DXXphEz+6C4tkI5ioQkOsEGyQe2XpWijnOzm3Z6p/BnxkNri6b2N6
X-Gm-Gg: AZFdTZe1vl7eYQaBApPGc7VKjH9BtnS7CKYXKQ4zXD/XqrCSrVjFqvfhU5Cl+hmWRr7
	xKXy7gGzYdTIjmpj/IOWw6nTXHpgPAGUvZJN+p8GwDpVBk0N972N85YCGr5ez43aYyfRJtVopUv
	VEyPbrH0k7XcNTkwjyTh7Kt6PmsVRMiFR7BE1UhKrEAZIba2LoEu4JCxiyj6Yu3K1WJtyUZgwRp
	LBYjqWTu6gVAF9OkGC+lGNIN9e0UERB5pjjUNR/13/wykpwi9sdpohUtuFlkUIXTv+bVoBruj79
	kQwg9Ubywmybg02JoOmEZmyWUPeDLYFre/zd3H1eC5Cwx3aQZNsYmjsUrPCEesqz5m0xZtrunN2
	5Al0BNJfluAhMCg/R0Rk0UT3GejoubYHncfKRZTW/psFxiUX8miGnOvZZwpZ0nIQk7mnL/CK0v5
	Yhoxl4601oITxtubhrOq2m4mr6fjQ+BOYKiIbUiDLwp5QJs2BM3DqbcX0PBAMd/kedFLF/bgx9p
	CLiE+k6nQRo6+vlFFZsLIiRu82oBhBwlNGDLHcDDCvSHSL+eygzkmVJap0YRL5wAr3Sekbc40SZ
	0hmr6J29Z2gbWv5fqnWOiFsnV40bCXpcIlRo1aNuRxzhAFBV0NFVDRjZ++eohJ5ctz0vYYgpeVC
	huMYkj64OgyUP2VkqWds44BNta9d1pneR01WJrDT9VQXckiexJgSR6Z/irkhr9NMh3Tfouxc7Cf
	Coqg==
X-Received: by 2002:a05:701b:4504:20b0:185:33ab:4d55 with SMTP id a92af1059eb24-1b614dde91bmr514064c88.29.1796933840522;
        Thu, 10 Dec 2026 12:17:20 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b61570253csm786758c88.7.2026.12.10.12.17.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:17:20 -0800 (PST)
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
	devicetree@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v7 5/7] dt-bindings: clock: ath79: add the UART1 and PCIe PLL clocks
Date: Thu, 10 Dec 2026 12:16:46 -0800
Message-ID: <20261210201648.76083-6-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210201648.76083-1-rosenp@gmail.com>
References: <20261210201648.76083-1-rosenp@gmail.com>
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
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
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

