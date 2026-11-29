Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916877;
	b=xmcNMl+0TXUhHE98ZidYtZ/Hph4dNGCCgg3kOg+7KAgUSXUCpLk6luiNdR6uh2MgcODq
	 +woId27yho2qrgYmEEBA95KpoYdsQItw1EeFKLXmux2hSwnai1OVkuNDs7IEZd5ZpXEHG
	 5+5CJjPAORN+Q9vrEH2uInF3aJdFV4YGJg4jr5iL9hoCjIUSnc3DiMxp33nWVv3iJXo4q
	 7TKtpPupr7kCoXq42/PL/YUMmwOkCKtgzJn02dMmN7DJyDBztiDwyeuwyPpzYfUDH2VUA
	 6YOJdLfVP6U8C31s2FLsumudeYpvC8Zhwm6Xta68WQgtdoIz2iH+P+RFleuH0zRfZcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BhIiGoNsmbPnxwcNpeJkWMxot0DjA/c5P01ozL8Wc0o=;
	b=eFg6uekKFe0OtswJ8r044Trf53qYBfvri0B1b0YIvKGC00U7tQkeHDawCoFdL0Qek1L2
	 wGstD7AInfr++HAQ4Q4rO+BAs158mdeWHGt9mRAIcfiLMKKCRcwrNjnsrC7+92gpOBQNz
	 YADy7aoQaW2Sem0v0iZL1Hd3iR2Rv4TH8e6Vvge1f+pv6UajJLUaypEHqiEkZvGn+zB0z
	 jZZWw0Y0P5hyG6749Fwnxsqe+W3uN9q5wf9B+oc0HJWjrivxhrjuV9Zd7FefUKZBsj8LI
	 TBLhL4rU4W27+9h1hEZjM6/MUl/XLo+qyNbeOelfQhvQqcqYlfhIb5X99JYA81/TS+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r6a1A8P2;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3249606A329
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 01:47:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3249606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r6a1A8P2
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so3669c88.1
        for <linux-clk@vger.kernel.org>; Sat, 28 Nov 2026 17:47:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916876; x=1796521676; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BhIiGoNsmbPnxwcNpeJkWMxot0DjA/c5P01ozL8Wc0o=;
        b=r6a1A8P2oluFrCjZx4/FVcjBbdQ9Sp4CM3wogNmMPzFurP1lzP7REDv+7R8na9uR0G
         R15fg6vGZqvipgggthip+EY2j+/qt8Hwc1LXY7foMZ+kt61jwAL79mMSwtaj2lygX4kD
         wJMWaS4vJ9ag+LAsuMn1+1YQZ8U2LF/xfnKkBaY7GxIedRDVMU33FzzFIEwfJeY+wFvL
         AkMI9VOrN8CC4dYKFmPKCxeVEMRf4SwSA/j97npPdVoRqHNk5R7tojjhvgAFWFbyqCks
         rnObPK789wn0wlt1lyYEpfpjf4PXTBvohcpBxBYqmMUXNCv0in2EMKd/2vpewT4jkJio
         CRXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916876; x=1796521676;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BhIiGoNsmbPnxwcNpeJkWMxot0DjA/c5P01ozL8Wc0o=;
        b=DxxXsElyj8wf5+2/S8lJbyw/SE7RFy4Kz8lWIoERe3AYa41hWLUgDdWxxf4LsxJNlG
         E3mBQmMLchof/Plylocy+PlEha+3Gos1oE1m8OqyJ3W0PO/MkTgx3U1l7L9wsx9vC0C+
         ytQtxSaFYLevAVdTnxrRy5QnVcUikl6M/OxRmJLeNBQQGzqT3odhBOSSWrgWhIm4y6HS
         T2Kilw1KVK0OnTWa9iC6QoEK/kwX1E7DnuAZhCY6C7jcd0CRzWdW+RFtji1dNJS7wl/a
         CDmgqe7JnZYvIEEizEetrz2Oj6XFZRPxQeP4ooMFz5WROLrMO2EIbgM7mqAXPAOSSi2O
         jqBQ==
X-Forwarded-Encrypted: i=1; AL+hErFYleE2IjcNVf26PvrTZ66Ze3dEvT9EMtNAixF2O2dUcHb7Dt4ua+4Abx90iF0SvLOChY2JwPxcymw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9PS4SgbqyIYBf1Kjo+htXdr1huHLF5NkDVQ2uRifzBWeREj4kv
	IAw2ooWvMzgz3pFV3IO7mMocvf+DWiwGqKkpymM1w23hjEwAeDRuAU0pm1LJVo2g
X-Gm-Gg: AZFdTZdAvJqIPb9nkqepFjhUGwCh57O2h0j1X2t8JyCaRwVglFM4fNZmGfNSr2OMgqQ
	OqGF03zACRwGo+10w7CawMFQ0K9Fo22ymrx2nFP35LxUtF1xBqz8elOTj6Q5kuMkB84RqgDUlGL
	0dgaSJxlUqDtca5kHZbXCcUEXPSymTpki9zLvNeU7Cep72AV99rsYk6Q9jm7Qr4SEJ5F+Vi3D9i
	XsE+rdN2v51fAvNrd/mXIkliXD2ZEjQvEWpMk5beMIMIZcW9WH4+MYRkQRpALN+qYngry0t3f3w
	PqXAI6U1gA0A0wtJvrKDtV2wb6s2rRcosTK+rn+QsykS4EomUvNsbbwVFUbP9m5gcjMGr+jzJ0w
	pcQDtGJwTtQonG8rhkx9I28nihJabxq54rbuGDFG5GLLmsAou1cir5tpXCNU2DqTVHwqwZgDTNW
	8pE+dvqqx7a7nQvUbC74y+uSun4F6b9HmWpuRaovs630wmo9Yd+hc+rn0ZAiBzlOhYw40bw2Jqq
	QtH1TipYPN4/Y+/+8w+OEtZEmJ3lQEjGavF38jUL2NDzJjhXhR/kQlXUqTbnyiGg2Amm8u4GXbz
	x25HCXbTPcoTu/XF1rkqhwqF9kkDxLv7iv7kOMvHeDo+pCCznRv6aZPXd+QFgYg=
X-Received: by 2002:a05:693c:60d7:b0:386:a01f:a31e with SMTP id 5a478bee46e88-386a01fa8a5mr26425876eec.29.1795916875787;
        Sat, 28 Nov 2026 17:47:55 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.47.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:47:55 -0800 (PST)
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
Subject: [PATCH linux-next 06/33] clk: mediatek: mt2701: Keep CPU mux descriptors alive
Date: Sun, 29 Nov 2026 10:47:18 +0900
Message-ID: <20261129014745.3375923-7-akkun11.open@gmail.com>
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
2.56.0

