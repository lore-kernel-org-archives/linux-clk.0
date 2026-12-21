Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860687;
	b=nu/PHB/celwsDS0L0c1borthROHA1N8G6sW//ZIWo0GfQzU3SV5r+RJYtQhs+RpAwmY/
	 T09CwQ0vVj8UXkcT/GLupWLDVJ+tFOYtI+p+BJbi8qKkQULQe+vipcnvSrWvb8MbiD3F9
	 CpCgnxqSN+NHXyz9ai7e5KWKMBhBMxXgyAXhOtL848SK4Q7V1T/467dcUaELgHcMwL3Wl
	 OwQzXZg7YNqbDw4tTeAOKwklruCcLwjKncmwcRTk+oPPmplIddJt27x19n/j20Yld/msM
	 nSboohki3qHX4c5YkFmPILGQSiIi5fe2x04Xmcwu/27II4A7tlOint3U8B3q2uWAv9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860687;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ef0nRF0hQa7fzGp2oic3F7R5QIXefjmv44Arp1Nd7xY=;
	b=Fg0bZfysYD/Nwgku/4pzXkek7s7b2qkxT1L0ajpjPSIQAv92MDCU5ELXBV/ITryPw10n
	 kkeyxvfnxmqqjqqXlXu6hCGLrPCSR9pyOzxB+KGt2nUnLKQiuq7Q8BnmZNT4e/Vfr4jcq
	 pme4vi+1e7RVVtx9y/WuWza6zL15UYEt44Rh/KWs9s0F8EYgdFxkVkQ7MdvOd9TwNGUL1
	 KTqI+Em39MljLWScWdL+W0Df+jXvJ0j8rvmXDEkkHVPxATdWMl7nkIdMCbtQofJ6eWnwa
	 QJf9P3iA/uZrIp3mp9Bt+wG4nArgVRMppMq7cO1IMjMi3sJK4rSu6io/EpmxgUdl44g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZmsTCd93;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED7ED606A33A
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 13:44:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED7ED606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZmsTCd93
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38acbc73b74so156587eec.0
        for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 05:44:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860686; x=1798465486; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ef0nRF0hQa7fzGp2oic3F7R5QIXefjmv44Arp1Nd7xY=;
        b=ZmsTCd93t80ty3PjOhb0u+gG2LGLodSjnqueGjHMcCc+ReBF/uDBEgyqb4laMIF8ES
         NP54GoSIo10uTgELm1Hv8wKZTf9ZWBnpDTXwqweiVJXj9dbup2MwyrNa4GPO48VOYBA4
         qbaxXkMyijAO8z9zi7a7SrJqvitNcQxqXq8pL/nj7BYamMV+72wP0s8RzLkDR39fK0eO
         7xztN3frMfHD5FgKpcvL4KKj7wyOI4jBFEV5xTKkxW0l/Z9tQPmscdbkVuRtP+5RdqTA
         DMv7kbKac/mk/6PMwz0o+4VUXNyKjLvKyyax3M+qQ3ii/YG7LBUN9BIfCAFkkdIg6axc
         qKlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860686; x=1798465486;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ef0nRF0hQa7fzGp2oic3F7R5QIXefjmv44Arp1Nd7xY=;
        b=gCWQzKC2BmjD57H4plqgjPLYhefGCUI9PDYpLWFQ9ZoA4v4w5PHC27X9x8X8qJXh3r
         u79n14f8lA45esv7nW/YqVun1WfnDXNfzG374c9Wwb46JUzJ3ELS9qbEQqd+8AWNZ3s9
         1EUYTT+8jBaxxE+yOCjxOamKJRgoYGCNjNH/SKMmQ8KYMATZjUEOkKc2rq5nErHCCgQ8
         8SsXpIQn81zONAbSdSDyHZ52yas2FshwtYWcHVhN67cjEdDmIGFQFHs1cMop3DNWCet2
         MbfRumKlgNK4VltP4PBaU2l2HvJw794TcQv95NqME0oQTyUp8V+fHJxPB3kAIMenn/FW
         YwUw==
X-Forwarded-Encrypted: i=1; AL+hErH6F8xkN3aJS05M9yiZbybRhkw5wog3QD5L9WdISIC0+oRajg/9FFSniXA27+YNU9r8xM9VdB9rciY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMizLH7qfqKNePzLjP5FRsWG22B3350UXXh+Qhv98WUIzvPEPz
	GnaDS1zK+12baOExBGEpgH86aCucWQTrZBgtPd8HRDCM8WE0SdFVdhNE
X-Gm-Gg: AZFdTZdQucFmWJcPJQ8dOEhX8UEJH5t7yFhFziRTVx9DJWS/heURUP6bPweKaTiOzQ8
	k2lhkHqOcIILAbWeoO8al/2fP8c8G8qzud0V64LEFOuFELQZhtXApDuDi4LV7Jhac1qkzh1YF0m
	JDcn4CL21D80895SWObQgR2/9sV1RfEYXmUeMgiGdGfD+j+igqG4rCaIbLoGuJ3InKLLrLOqFf8
	mAsk4FdDwcl9wolDOnvCr+mMw1iB0ILJ+8QJ9mkGpDA1ANi0FpTsWgdFfLwCiY+XPoVXi1UrbAH
	C/uOr/U+BF0AOC9/gjBfFUNOezDrAd9G6Jpju6rMhwTYBvLW5zFWuaIE1f/siOC2JbWJ4H4Cwky
	18DqlMBGcHzyxmSzftC6L9O7lTXTcRKFRonN0n+sWPVAE94RmAedlEdv2VRFAKRO1ejijC4+nZ2
	KoOfejzsIbiZ9oV0BIS5leIrL/FCoRvijFaH69kXuW+6XRFy9ZP4gsRZU4USTsOs3HUqF9WjQri
	ZmbsYXHNJvPon8EbXtcbks7ljXND6Cjdinl6EFxl7UyIcPCu6CqyWeISnOQx03cW1cNuL9egIn+
	x/LJQN2odHc6Cx6K7m4IjjrO1JulTFR4RDoljopvUfGzksWoJwsBcpN0F57Iwgg=
X-Received: by 2002:a05:693c:2397:10b0:38a:bc08:b9fd with SMTP id 5a478bee46e88-38ad4ac6d65mr20331eec.10.1797860686112;
        Mon, 21 Dec 2026 05:44:46 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.44.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:44:45 -0800 (PST)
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
Subject: [PATCH v2 06/18] clk: mediatek: mt2701: Keep CPU mux descriptors alive
Date: Mon, 21 Dec 2026 22:43:50 +0900
Message-ID: <20261221134402.3672780-7-akkun11.open@gmail.com>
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

The infracfg clock descriptor retains a pointer to cpu_muxes
for clock registration and unregistration.

Do not mark the array as __initconst, as it must remain
available after init memory has been freed.

Fixes: ecc3a07f599f ("clk: mediatek: mt2701: Switch to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt2701.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/mediatek/clk-mt2701.c b/drivers/clk/mediatek/clk-mt2701.c
index 5ea0c4acaf1b..73df452e1cfb 100644
--- a/drivers/clk/mediatek/clk-mt2701.c
+++ b/drivers/clk/mediatek/clk-mt2701.c
@@ -479,7 +479,7 @@ static const char * const cpu_parents[] = {
 	"mmpll"
 };
 
-static const struct mtk_composite cpu_muxes[] __initconst = {
+static const struct mtk_composite cpu_muxes[] = {
 	MUX(CLK_INFRA_CPUSEL, "infra_cpu_sel", cpu_parents, 0x0000, 2, 2),
 };
 
-- 
2.56.1

