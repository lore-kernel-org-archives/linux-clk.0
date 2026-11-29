Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916863;
	b=2IR/1l0x6ZPnA3rnbc7rsQGFXp4kgQz4d5VF/g9OE0gPyD76DpePlMH+11HxVyrgka+q
	 qgObTmSvPDSSYCRSarrtSQfH5RY+3N0IpRXj6FHMKoJK7/uA+ydCLeCi3fZcPzqvZ76b3
	 P4CLSatXKukm2ZhoLpglpRWJwyLrA7MECB65OeaclBFyQQvbrCB/ugAezdMSo5szKExPO
	 zXr+b0I7VW0du4HVV4DP8a45dmU0Jp3ZTl9pwwJkf174BaHotLQ6W01tff0W3ZQXDmzfw
	 7SjKopfBX32t0K1up9aqE1Lx7EUSN98DB1l423elclJaIz3nJk4UCn0TbZ9gB7pG5TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mvfHqDriEeYluYMcAytSrIm1xnINdZjUJ4rLNXHc+fo=;
	b=XQR4ryhjO+1K2imqZbxVJx+hSmylQ8Q4HcXTk85Fa4mSIKC9xhpKGha9PcQ3R9pzpyt/
	 igtXHMJKuVtk6jhCMj5FIwriUwLCycKlcwsT8jUn+crmI9O4mVihyuQtqMQz9+a/ZYfPV
	 WbbdvrUiTFvzWyhyi7p5aYIAqqWHHrY/HDNLwCoHNtjzYUvJVlnUtEbXUNfCJttmBHl9G
	 hDHjaG3BnqURMOCql5Y+vuLloREXqrtQGwzylotYap1LR0MZ1obcCnu9Gn5btZB5HwBUU
	 9oqTDAk6W0PbgyYqz3gJfVoiYIKDByKeThBp+R5k+O1PNteeBN6+8qz4BslhvGDWVBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ynG7lU/y";
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4DA0606A329
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 01:47:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4DA0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ynG7lU/y
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-33fb4680717so7707721eec.1
        for <linux-clk@vger.kernel.org>; Sat, 28 Nov 2026 17:47:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916862; x=1796521662; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mvfHqDriEeYluYMcAytSrIm1xnINdZjUJ4rLNXHc+fo=;
        b=ynG7lU/yhj3UyGpUweg9/wWLvU+8wx6IZU1s2QDJNYcyvFqjJ5r6FHfBGfAHM5zIoL
         UkQK4NQwgd4GFlh2nJXhcxRYpgA3wdH9IDFDWiPoD79WSEiHoMyv8WKAe3DMgneiz9Ip
         kdWGvMRqwT+cY/Ie3ziH7VR+/8k8LvRcTzjO/ye1ES7eMeT4NFbhjDg6AJhqJBFeU9uL
         xE2G5mGsy96tzYJLBf9ofmq8a/RQKsBMkSWKJBoPlXu8nIKHX6eaCM4UYpzVPxZBPN96
         OCaaK99kRkcWoZ9TMocJ9O/mLD5A8PCbz3NLwkIIXuBtSSSbuUtG19456hgFWuCHIMQ3
         K+Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916862; x=1796521662;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mvfHqDriEeYluYMcAytSrIm1xnINdZjUJ4rLNXHc+fo=;
        b=1wov5gaiXBnmAkJMin9pN8XVo35YQVfbOzmGKOoS4R55szH4l4ZPo1haTo1LvITj4S
         LHRVBWJfXTW4fZaDABbC1UXIovgaOJI9VsEzSyIS6y3i/H/yk3Ii32+Dqn4sIVJjUoIx
         MmYTZoLanM4ln5TQXtD791UoxBfICXEiBYybHHgxYddlqtbpK5JVwLb2Gzj5n/OEQNdH
         6/7jDnkAVBP3YEku2z8GpXjm7NFc5MBLVLx/7t0mnBT9bBEohUFemxrfN04fmu07BBZn
         zLcNvizSCN3RG+rm1rItVXeYX6KIKi9J202+NetQno85C8kfPalrdCpCCf4MEo4WBG6n
         V3eA==
X-Forwarded-Encrypted: i=1; AL+hErEKmk76taoDKx49Fk+xNxdfBaV5CLa4rEZUNaT43GY6RkkSNSZkZjMegRaX1daYtvLK+HaS30DdKQk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9NF2cXQsOpKbJGfHZnmDWnWNAyair5C5l6x5dd38lR/6hotyDy
	7eK3yr3pVPC/NP+b/85rgjpp9rEx2fdaUk6m6ndgV1CQQl4N1PBL2YyL
X-Gm-Gg: AZFdTZdcgv4kRCktnF6lQd1By/tSfJnnaKFwR9OFsm9W8xPDUuLhgxIOdsnuyuYbsgC
	TDFP4Mp5BaQdgAyJOgzwA+TiyfZ2ua8Ww5y2DTR4PAXVino9Ta9r3Tr684nxgRQRs1C6wRNHroJ
	QMPipOuR3n/I9w8mX7w0EuR0iC1z7quONDzlVbkYafEvb3Kuj5RtgFaxz3drB6ruyL6J3cdtRN9
	Sd3X5xi2QwT1uUKTBJIrS+qjlne9l60eJI0mtAlRlYRi7JoNhnanyZ6N11whRrmppwauX29BoLo
	5Xzhd2mgS0Pk3DN+WOFGjgBKOogrJ+C61QQi4LRKHtGz/mq8YrrdNbQWEPTBmDWAVuXEN7KR4u4
	0Wq+lsKVV+7QI0Yd79uRQYZIuYshw8GlPkGY5Vz3LdyZB8SjKlHovTAj6eF8RPHPChV4h7VVoG0
	+Y19F5Y7NkZ556koy/64kcE/WkCe+C7RpPtm6O8sHpbjgF8KDMeVPU8I8x5KI8KzH/uRpY271Y8
	PD7HjNiCtslU7MeuPJnFAWSalvUdIdE/N3JFtXaJHLghvpW0Vf4qXKNjzJpa9z2pEDxVfoJwogV
	5H1ZPIhgMTp4AvCTeaiOjxWFRuKnGd32j+z8vO4o+w==
X-Received: by 2002:a05:693c:41d4:20b0:386:cedf:5e51 with SMTP id 5a478bee46e88-386cedf61efmr13533988eec.26.1795916861926;
        Sat, 28 Nov 2026 17:47:41 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.47.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:47:41 -0800 (PST)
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
Subject: [PATCH linux-next 01/33] clk: mediatek: Skip common MMIO mapping for PLL-only controllers
Date: Sun, 29 Nov 2026 10:47:13 +0900
Message-ID: <20261129014745.3375923-2-akkun11.open@gmail.com>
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

mtk_clk_register_plls() maps the PLL registers itself and does not use
the base address passed by __mtk_clk_simple_probe(). The common mapping
is therefore redundant when a descriptor only provides PLL clocks.

This change was mistakenly added when adding PLL support to the common
helpers.
Limit the common mapping to composite and divider clocks, which
actually use the base address.

Fixes: 5a5a9ce0c656 ("clk: mediatek: Add PLL support to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mtk.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/mediatek/clk-mtk.c b/drivers/clk/mediatek/clk-mtk.c
index 26e5e177929f..f5938672ba20 100644
--- a/drivers/clk/mediatek/clk-mtk.c
+++ b/drivers/clk/mediatek/clk-mtk.c
@@ -487,7 +487,7 @@ static int __mtk_clk_simple_probe(struct platform_device *pdev,
 	}
 
 	/* Composite and divider clocks needs us to pass iomem pointer */
-	if (mcd->composite_clks || mcd->divider_clks || mcd->plls) {
+	if (mcd->composite_clks || mcd->divider_clks) {
 		if (!mcd->shared_io)
 			base = devm_platform_ioremap_resource(pdev, 0);
 		else
-- 
2.56.0

