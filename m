Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916879;
	b=Agzta9kcQMM147JwF6rVt4P2BYvRVfgwDC/HMwndaEuHAfmatx2PQteCCECBon5SNiVN
	 JPWs26GlALEJr2ETnxc24GSLb+wjEB8Xa1ANh/Of+l3Ba8WYEhXHh1sqeioY930je+M15
	 KX/NmXrxBGLgw8bBQH9y1QKnH3eYZKzXeZ+XSMNfAjTDYM06l9SxE7py03mn6jFZT/PCB
	 cT1zZSFj7noEuJVCX/TMzst44YbcoEYkcZO/CFXJm9eb/5OquPOql6XPISSQO+z7dXF9h
	 AKQoietleMu0g3HAVIYYv/DHsleKAoZZLLmTGbLdqMmdAl9xS4uhNJPPHjVXN9DslyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ehUYFSFTqcBikrwNKIDWwIj/OZSYnFNQEVEEVgWbqjg=;
	b=iI8q5zeZJwLDG18d4KT37ZuhjTleKGkpSkdREJd9LSw9iPl2zTRavRsNMmtuAPxqcyHg
	 ZO86UT048GlGJQGFs60BCLPBE2kCqaN/obFWMMu0+zAekKccSrIl0Igp9NKR/YanrMWf7
	 AEZmBt2647GRzd6mqqP+DxgcmnUVV8OkZnriT7Ku/44a1Ngd8VpDQEvKNnyY9eVDTX2kH
	 szKaxzfJV5qGEmTjeCaS+zXsMl4bzWZDEzdp1M82VBTV9ynFmzpSJvMZrAgijob1xqEyL
	 6raPM4nUsC5ZBEn9uIfaFE1EUI9HuQVYAoB0eDcnGO5oKogTkTu3jwpx5CQzjN9iTBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T1emPG2v;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 555E7606A32C
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 01:47:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 555E7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T1emPG2v
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-15ea896ddc8so15237883c88.0
        for <linux-clk@vger.kernel.org>; Sat, 28 Nov 2026 17:47:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916878; x=1796521678; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ehUYFSFTqcBikrwNKIDWwIj/OZSYnFNQEVEEVgWbqjg=;
        b=T1emPG2vU7Ec+05njdIz0fe/H1zD72Hq66yCJAMByNwLwXpPpPOrR+1nwlUDUuemn9
         JZVtvC42rOad2F6mFsr7srxGJuaEu1EypAZatlVWeAYjBjaPnhiMOCfnNkbnMHBBfuM+
         mJFzjT8q6PsAbjOS9pFFEL35N8BUF6pP5F9zgus9FJrTPHbaodfZsb8iwPUzokkOUrI5
         F2aAqQmkQtRztQKMBHtJb9k7r9n8AuGYB9qjetgzPpljWJSF/JN6W/0dwnsNpc62LKPg
         tf1tSmx9Bp0PWbQA9+N5RjXYc6rLTTxm0rOHAuLgvGt55r/Jc+6+DAC+LKMQdVAYTaIE
         XQhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916878; x=1796521678;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ehUYFSFTqcBikrwNKIDWwIj/OZSYnFNQEVEEVgWbqjg=;
        b=JGCsV4nqDsFqVERQC5SiS5JHIPfRZ8nPbVJRm9TiSZADqsnwGBarFR1hy8EFhd89Pq
         0TcygJeCNBU81pCKggrsrO1TDidqg7xQ4GLa7MNHWM/h87pRKmFGjwpFDIIwM7eAvL3S
         NsE0XietHjgeVmGtvxi3gWi2wx/eNjNKFzIm7Y6P05cteSvHh6ICR6UQStF6k5Kvmngb
         2uQhsLiwVKPQePWr9WCyOYQyeg6yaxvMyPoLyPaTRKPOrs7NeQba6eOJ3NqL78eTE+/d
         r2kvLmpQ9qWdM233PPYZybe1v0vsPVz4TIO2l2qA8pAFclimj4viU+CHozt4YVkNvv5K
         po8g==
X-Forwarded-Encrypted: i=1; AL+hErG4WDajKgdg3oFQtU11FNral4ksdnryhWE6TqzvmWHRrkiM6Bd6fmpVrRKtk8c6hVcteQ9OSB+1Jis=@vger.kernel.org
X-Gm-Message-State: APuU4Z9IF98T0j8vj/zv5pWLj/bNDLf9tnBscIL0efsXgxmvW216BW2b
	Gmejcdqz+wB2D+RmHay/dVhulMQJRUsXCipWHMCkffa1yBjZqfrJczj1
X-Gm-Gg: AZFdTZfc9aE15N3uvvUqSMkVr+tbwPaDmTUzGJFotZMOl+T1XA8VGU7xc+3F40r8IrF
	+b22o+iA63DDm2ixcqj6PXoda7hs5MB9yG1cpiEbqaCflCWesihrvhHEDM9d6wKkzlQ1x3A9N3f
	a18j6Fcwfgm9Llxy7rWSMvsdQMDBFAKUFEWgeH19+ck3I9WYD0R+r7uMt0EjlTeslZQyuBQSXKI
	c4XByumtIi9PLXOMyqp/PYZ1b96VYZ0gNVnrAUSSJyvX/ZAlN7IK40mXxyN/3Kt5LAzu9w81t8M
	c7zwtISvW87s8QmX5JOCuusSDXRKVvxWkJYcJmXitL7wprjXkaFQrA434k1t0IgonGcqifyhV1C
	FOpSMzlGg1TMUHsp9LXtThrfFHrcyZpGYbwIzA3aqC945C+lxWfYPVmduIyNeb9NNufOPumbuis
	4nPfscwoXmMi2vQUmh9Nkb8lnWTWxcrgJgmKTjlwp53DzoX7cmp/2pw5VBHBnT9hlObhnIuJsVY
	QyLz4bxffqPz5hwurIS2Fj6ZgZ7nlVrRMHsSz2CTxkPMg+yVSrerEUQKLCels0jJ99SFa3Ak+AI
	96WWP7pXTZ0Zhr/tB/j4Y0E4UbknB8vsZOzrL23RxQ==
X-Received: by 2002:a05:693c:8084:b0:36f:4981:da16 with SMTP id 5a478bee46e88-3857073f5ebmr26975009eec.25.1795916878537;
        Sat, 28 Nov 2026 17:47:58 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.47.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:47:58 -0800 (PST)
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
Subject: [PATCH linux-next 07/33] clk: mediatek: mt8167: Keep muxes descriptors alive
Date: Sun, 29 Nov 2026 10:47:19 +0900
Message-ID: <20261129014745.3375923-8-akkun11.open@gmail.com>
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
2.56.0

