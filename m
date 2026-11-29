Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916899;
	b=QcPfaHH0E2ryCYmW6yZFva3FkaBKR2qH6/xEY0VaeRk6M+/tgJzOLrWN1X5rcd/Cg9IU
	 Rtxa0yjSiXx3h+y2x+IkFTwFDF4hyFCV2VyA/NGKJeAUladT8w5dad1sQe5JMlbAaVn04
	 2YhW//2VpjsG1vluZX0pzQcDddKBJy3dl4lBcuF1DiPafCscIcZUDmxZAaAv0il7zBIzQ
	 BaGH6XRoR+S4D1MCkRpsYnenzCaI1KVzZgrrG10aVQ6JpyDJqVadk5bpuXlu+2yfou46M
	 DerpWeLuZYqhHJDhuBEJeeQQoQFrHWhPEb9DG7OgWhCAk1/mpo4RYUj6PjpgGW8Rv9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XEkloJ/jCwht+p5WvMyHZq5Xs//Og4faq1QsYPZk/f8=;
	b=SZ810fyRbgMbmMkxEof3GX/NmhMv6M9kcJEnO1myNSkysTviwyW+fZVkUKSCOE4Eek/4
	 HvDAN+t2e4IB6fN+tBoSmgLt6jFXMLPfFH5etFgSWF5t44cwuovYenDVRmrIjHBMq6T5z
	 0WnvLAxNpv3s8trsI7NO4cntyRhcqPfChvi61AGEGYaAzm46pOK/RhbH5f2HhJEShmVZK
	 KXDTMJl7NY1j7QAngNs1oyvp1OMLCTEkTv1yu4EDiKjLHJjf1kYfPG87vGQ74K98BAjqg
	 SnUL080pSAXqkkCGqxFzDyXnWd1m8G0Ga4PgobzCpQH5DbDXvzwyncZyDEmt/XhHb5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KMV3+zJk;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5A26606A324
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 01:48:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5A26606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KMV3+zJk
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38644aedba1so15130501eec.0
        for <linux-clk@vger.kernel.org>; Sat, 28 Nov 2026 17:48:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916898; x=1796521698; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XEkloJ/jCwht+p5WvMyHZq5Xs//Og4faq1QsYPZk/f8=;
        b=KMV3+zJkBGvpF535CGnFHvlZM23UJAzL1xSkS9VNmebcPqf+R5JcDFg9Xrrm2YTZwz
         F+XjNTWf8XDYErE9VYga/VuUhN7ANouAXURVpjMyf3lusU5AD5mzBYqgFY2nAmSKSWQ1
         ejq5RrnmRhLYR1g7p4vnbhojJZIveOH3oEsHRNhyNcZNmDywIGsGQx/t0VqgsH389YBH
         o3l5sqjXwckGbLs3pNmtt8YlTrr+714qQvQxMW/fvYvlHLWnszptlgzdmQZpoMR3FG4t
         CB/21jCRhJDXtlqbTRSkWv5DrxaKin1rD2JzTn/YN+Nt1dBZWpxhR4PfnDq9jUiMFyMu
         KhhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916898; x=1796521698;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XEkloJ/jCwht+p5WvMyHZq5Xs//Og4faq1QsYPZk/f8=;
        b=Y1+0JOhEXQOBlzScADNCA4q1gR78rEulMARvv4pIOMKjfeckWxBHXmWpMss3cn427P
         lgqd91wGb8pxdiZ/Y8otxW1aDuI5qzdKOAQp8EcxDISunJ81lVDvasDKJ+yc5RNZ/mkA
         oflUhu8uJ9Wkh6gPQF8EIDPKSWe+RykP0YrYvaJt1q+GCElTqsc0nTE5gfd/JzpQRt3j
         Cs3u/DDqMr9z3U7QlUcNX3NilAFNagtimSuorewvURmiyGKOL6TQojRRi3QB1fLX3I1o
         ksStCLPOU2xUf2z0E6yWpdw/c4R45ozwqg5WNMRuPH+IRXM7zDjGwuce5gxYUc7waSav
         vaew==
X-Forwarded-Encrypted: i=1; AL+hErFZJnO34mFlPW2hyW9Yh6Xjn6hnTMQDvv/zoPskwh3PJsYgn3LjYFos5LlowvIVDc+Ut0p21uth6Z8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+wx+XGEFRfnkvKxKXh0uOjvHvaHb+Lo3z9DbyphfkTpGtUH3wW
	bI5J3imuIRUpsXfccq/dr0NcbRwZXJbSD+8c2MC+khEgkMBYx7/C07LI
X-Gm-Gg: AZFdTZcnu5j6OJ4I/uD+gLJHHhWCdCJn9FlhD3NVpbn7vag84OqAX5020w6bV9lqhQn
	gLoN4PyyR4IbhHJcsq/B5InjpJyKH6NczmhzcZr7zZEgVwBohZEjSEnmjHYDJf7cq4LBllxu3gA
	UL2CQatSnnHCp0sDaiZGlrMc32R55nGAHsMvs2d+vaWlPzBB2c3ZjT5wb2qXLHMrzyzZWgJ41qa
	crCH3tmTE0uSjWMHnrAXATAHbEzFM4Xdi47aN8cMuaOvUEFcipImTSYh7spX3mH2Jc9I7EACWUA
	15flO1pjJGx7gHmyvqOmNSyojLMoXUbEA3NJNWSmzMJe/OA6jypVlOACG+dQyt4sSpMAxd8WdKF
	Qv5mjsT3yBKVntXe6IyWxMAa5ZkklBU3CwZ6YHTrme+6xUqRixMimKllDx03lJV/7Wa2AixRKl6
	h1BWvkTsjIx33PH2aUk7sSxcfcFRKDMmtNvg5r55aHb4S/TiTN3upWpVeDDeEatbYRSeVDIeVnq
	gVKXTi5XxAs+TPOqgj1XH+ASn/PssYbPLHLbT29MVcCuMaTUV45Xwqhqbnet+CCC3qj1UgttvMD
	KHtoV+b2aOMSALiSKt4lzDKV3NKvC8Rj89RgmaN7QQ==
X-Received: by 2002:a05:7300:c01b:10b0:386:c3c2:a37b with SMTP id 5a478bee46e88-386c3c2a444mr17417248eec.4.1795916898006;
        Sat, 28 Nov 2026 17:48:18 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:17 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH linux-next 14/33] clk: mediatek: Fix MT8173 onecell IDs after common probe migration
Date: Sun, 29 Nov 2026 10:47:26 +0900
Message-ID: <20261129014745.3375923-15-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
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

Migrating the MT8173 infracfg clock driver to the common probe/remove
helpers stopped using CLK_*_NR for onecell data allocation, causing
a out-of-bounds registration due to an missing dummy slot for ID 0.

Add the missing dummy slot so all clock IDs stay within bounds.

Fixes: 8c9dacbf42f1 ("clk: mediatek: mt8173-infracfg: Switch to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt8173-infracfg.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/mediatek/clk-mt8173-infracfg.c b/drivers/clk/mediatek/clk-mt8173-infracfg.c
index fdd994736e83..2feba32da252 100644
--- a/drivers/clk/mediatek/clk-mt8173-infracfg.c
+++ b/drivers/clk/mediatek/clk-mt8173-infracfg.c
@@ -47,6 +47,7 @@ static const struct mtk_fixed_factor infra_divs[] = {
 };
 
 static const struct mtk_gate infra_gates[] = {
+	GATE_DUMMY(CLK_DUMMY, "infra_dummy"),
 	GATE_ICG(CLK_INFRA_DBGCLK, "infra_dbgclk", "axi_sel", 0),
 	GATE_ICG(CLK_INFRA_SMI, "infra_smi", "mm_sel", 1),
 	GATE_ICG(CLK_INFRA_AUDIO, "infra_audio", "aud_intbus_sel", 5),
-- 
2.56.0

