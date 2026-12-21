Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860703;
	b=dtALnFya8r/wRNOLZUZGGWCHnv/zczgnRIUuqqQYdGx3SbyVrtmC2Bw9G2CZ+Qdt2JU+
	 T7JuwDbeoN9nOgoQcY6woNa//0OoUFk2xAc0Cu/sLmCC7wLYYvMZ4HK/U53GB8gbsOap1
	 cN6H3HBAGSagITK78IQewhTJmRwrGNks4L/ga6AJTpEoNVk9IeD15atnLF/y5JJhuU/ha
	 QM1kq81m0jR5siz8I+TRjbT4VmedI/q/xjco2JZ+zf31IbY941lPs/BP9MByfRa1zJ2lL
	 bYDOssV5uM3vIr80XL17+HEYeEKWnQrkb0T4QV2uP1JADv/1puthR3RACOej/X2i1UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HT2RY+30bixJkzT4tsRTLSl3DuaCsTgNkgTIHdSz6+o=;
	b=kP2D3qfbsEsxo/D+J+nsvMnbWBwwpxxSVFYufvJlqwPdy5A053h2/MSH3e89Ctxca5/4
	 /q5oLV3YixceLCEyoFtsDmVV3PH05RjwMpmOMIBQaMVQhb9oZ4TjxsywphBTwTbWbP1kL
	 KqNpRZa5GcGYemJgOV1tqPneVpBDeuKtaofwlcF2y5C6HNf+Io//YlsFwQ++JDbgX0Y7v
	 +VG0cAGfGu1P5qB1NIPStr7n9263HqOldcht2BUBezNGbpfwC/js1bUG56qOV7NDmMQll
	 jtD+LO15aDt3++U54hI/iwUn17fIZo7Q/Oj9/p5fNCXn8cMvXkDqv/yAHiH9l+zJzIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LggyO0jL;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 725AD606A6A0
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 13:45:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 725AD606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LggyO0jL
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38431138772so5016914eec.1
        for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 05:45:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860701; x=1798465501; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HT2RY+30bixJkzT4tsRTLSl3DuaCsTgNkgTIHdSz6+o=;
        b=LggyO0jLUJ3rStilppuTRKXabnU0M79Edbr/dtc4JkN1UpwZtEgrbSZGy8bqFIPFdf
         /xS6BPq4NOnSyBxOzv7HisDhJPkCFjpIOVOpC2a+77qWmE+Gld8D3o6imO584BNbPsNs
         rTkKvT76BGOGcOYn5Xl/dDK0I+gln10qKwdOzB7ShZ49ggIE2jz/gr0v4hwGRqlKj7k4
         S9e/HYy8UN9szRqYsCXAiQJVCjVTzXePBoAAWJ+/qUOreXnC2qZ9uDx7nJZKkXPZscDI
         1lhtLaP5+bZ8Q0RBRYB7O4tjx25jXRtSrX5XTeA/Z3IUQLE6eOMjOv6bFTW6chUujP0w
         BOQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860701; x=1798465501;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HT2RY+30bixJkzT4tsRTLSl3DuaCsTgNkgTIHdSz6+o=;
        b=r21Hz/KPsDK2ou+gg+mDPcQO73oW/Q9nL2I1iAYOeOfPheGREB8W7gyK5l25qlzhXa
         S1ofTd2ODvKbhOa+Jd6vd1+kGlEVjHDSfzR/+Wn4r1QfUV4aLMrQJ/5CDc9Mpsg9R18F
         7Ct/6ey3eqQlqv/Oz/5weLlpG5blIuANTY5FkzTr/m06VQaxnMqBVM/IBh75GSmqa3y9
         U0hXhgNFkcX+vVbT2Y0NRPcCwV3F7PTzXOCur5Wxh6c7K+vIeKtTQEud6Kue8rGzDurv
         VfggIw+FY9eAoTEIu1UiNxmbgaIRIOMNrOeXNKz7lJBiKO5HxtYDdr40V6KPt2xUgpK+
         i7gw==
X-Forwarded-Encrypted: i=1; AL+hErFNcGAbReCz9stiCbieXgj1ryPFu8u8NS9F/CcutVxkIjP/WLGmkeZvAgw7098F70tQSBIrUSG77F8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEP6ZegC1Eee9F01oOiIMNVE1BVARvWM88/v2YPPYAUQ5bRp6Qb
	aCD3Hc6VPb1y12ZjMr9iKgUcfEcanUqdj5R9tzG/C8+WSMrQH9u3/rIa
X-Gm-Gg: AZFdTZeSLz8DLbQBE1+onELUANiPdANKiaWNvtyUf6vhVtP/w2OfhHYyUYan8beNp8A
	e1udAzHhXGhxaFqZwefHiklJWxRU1r39WggecbGc2fmHL3K1kvQL7+dv8a4vJYy5klzCKoWpSIs
	bT8Bw+DeKDu+Uv+oy1rIgHmh4G07G/1U4VzR5l1L/0YEG++kPGl+sgVW5UZSeDR+znQIEEmd/A7
	i1KZZrxx90NIo0zIKhqlB7YN49rDDjtF/7Mgf5jIOGrVwAD1H6cQz7KCdNrWLA4DODtLnhU8LRG
	JrOzp/kAmOi+QZNKLU1aQN51W9UkR2HHnXHNIuDXkX9l+wTxiyvkxxtAHqZHfQWJUsBCIj4m+G9
	ffP7u0BCOHIQT9jsWc2hFbSmK21qtaYLO+GG7Fky1mDKJuXOayjitW6TRv+wtyIR6GCICnRlcaC
	PhWymRx5dYKo/YEG8+Zx1PgY39zN/y1c7hYY3PduGdbvRpwgYTZI2RzMt2xvOa5Eltjl9pO6ooV
	uQ3j1xPh2IDYcPsbFUe/XSv84LWxZXCuH580neJ39XNfrVLV4VtE2KbP1dSmzqiRjAsYzYEXbs1
	r5XbxkwbHMLc5h7T5t2x4FuNL4q/r5I5JxA8FyvrerTgnKE2a2IP7fS0Fb4aRlCElRVahh4oQDI
	m4gq0uz17
X-Received: by 2002:a05:7300:6145:b0:387:2e08:8085 with SMTP id 5a478bee46e88-38a9a4d9148mr11310872eec.31.1797860701282;
        Mon, 21 Dec 2026 05:45:01 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.44.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:45:00 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Ryan Brue <ryanbrue.dev@gmail.com>,
	Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Daniel Golle <daniel@makrotopia.org>,
	Jianhui Zhao <zhaojh329@gmail.com>,
	Ryder Lee <ryder.lee@kernel.org>,
	Sam Shih <sam.shih@mediatek.com>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH v2 10/18] clk: mediatek: mt8167: Keep muxes descriptors alive
Date: Mon, 21 Dec 2026 22:43:54 +0900
Message-ID: <20261221134402.3672780-11-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221134402.3672780-1-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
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

The MT8167 topckgen clock provider uses the common probe/remove
helpers. Its remove path calls mtk_clk_unregister_composites(),
which walks the original descriptor array to unregister the muxes.

Drop the __initdata annotation from top_muxes[] so the descriptors
remain available until the clock provider is removed.

Fixes: beb47f194207 ("clk: mediatek: mt8167: Convert to mtk_clk_simple_{probe,remove}()")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt8167.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/mediatek/clk-mt8167.c b/drivers/clk/mediatek/clk-mt8167.c
index c88c41aa7fdf..d05523294251 100644
--- a/drivers/clk/mediatek/clk-mt8167.c
+++ b/drivers/clk/mediatek/clk-mt8167.c
@@ -519,7 +519,7 @@ static const char * const nfiecc_parents[] = {
 	"csw_nfiecc_sel"
 };
 
-static struct mtk_composite top_muxes[] __initdata = {
+static struct mtk_composite top_muxes[] = {
 	/* CLK_MUX_SEL0 */
 	MUX(CLK_TOP_UART0_SEL, "uart0_sel", uart0_parents,
 		0x000, 0, 1),
-- 
2.56.1

