Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798669869;
	b=cwS/4H5uYb73whzGINGBxNzSpgqt276va+XGsd5hWMExV+n9Wvr/CPCvvHB96k6muuYD
	 XSIZuJHK3vY8fBj1ygAPhLmptR5hDh7u5g0rkzO4AXiPBzLrlpIGXkQ+EnUJcOP4XDU7m
	 QAAxzA92FT9V8GEkEZUXyZbqmFLFH3z/zdgo7DdcjiVkurvGRTK2BRJ2TYV7FtiIKm3Tr
	 Ibi6TxFBqDjjqK1ky4mMjaLe4XAPLuRTg7IbfurpehuKrr7o4o8QFRhbF5vS6VUbXyfAQ
	 Fi7BNjUMcfNjrGsAh/CXpEzVB5fvvSjg6rdiHc7unb3WfHjmcxG8uRnsI721rbbCI4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798669869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Ib6/dh/iPq52dFV4QxqlEY+6Yc08eQQ8eU6kq4P9FPA=;
	b=DG0Z4Ivo0Du36Hgib3llcLJxteoy+4kg/v9cK9Uaey3gRD3fhwl5RAaxyP++Vi5NcB6H
	 Z07sQ0wkKUh4P3MTVPKn2G68bywqxs1o2FqEToCOCQt3DyL4XuP3qIvFdco4GLmDzkPdL
	 uKCUUBo79mes3j/RGVIT/ZtOOlwXunbQQroVAa/YSgEodR+7GRSVGd9wP6oFLmA53YOBX
	 k2x3Lek0u4xm2t+FKYw46o7xuh1C+y98N7J+Dppz7xOQaWA6pRHgaOdVqL1RRZEda/6Z5
	 zYVRN/zVQ0BRyq564ryO26OcMu0DUERuxm2E39m6HV/rBeJHrgjbq3cWFN6xqyokQsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Qez8Gu8L;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9933E60A2621
	for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 22:31:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9933E60A2621
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Qez8Gu8L
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-49d05d51553so53895595e9.2
        for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 14:31:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669867; x=1799274667; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ib6/dh/iPq52dFV4QxqlEY+6Yc08eQQ8eU6kq4P9FPA=;
        b=Qez8Gu8LCcBnNTYH3N3KpE6Jcfdg6XBEyD3S/mXodvGuD6xUuVbiKoQptbKA3yMnEJ
         vDAUUsb7AS1Eh81CkujqaF28DV4FT3r2+P62RkMCOfwmY4t3nnmKdV/1iS3DlRf8ejfZ
         Dz8JLtWaum4Vl9h1x7s/EZex2Ga6cyb6uuMuKGpas1ykZBn6pXE/8Kd33n2Dzr1e75AQ
         kcKadIx/XkXPoN6zf6d6lecysWna8n6vrxXvDDx0ne/VPAXFOH/XQ8FlJxIYV91iHAz1
         XcwacwySOpKiDK6FE9+UIrGqg0qsRj3BMutV9Ac0fLZZjV6KRptRZ1ztRnsRPJRbmlsU
         4vpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669867; x=1799274667;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ib6/dh/iPq52dFV4QxqlEY+6Yc08eQQ8eU6kq4P9FPA=;
        b=nFVDPDWvX8/3kq5CbdXezuqFHvFJLc0YZQ+rJ96yndkbQ4Evd8HTsYTABeAurN0fUZ
         10mfIo+WNNBGZPOZjnjqS0oL+Pk5LUv0rx9nAKvXcctefBrW6GQhcdIbz/3KRBO0y3el
         LBt23gzujhMbNm1+qf3Kc3YXkNlWoWp0b/vWk+gkac/X0WkjlEteBnpCCOvOiJIH4asn
         y5Kgv3pgCZYvH/Mz1oWzOqySkOqkJs0w9W7pcT4iFEwny3x3sFQqSdG7gRTCCLVRIFiq
         23+ECGCULe+AZ5/UZOWci4NdSB0Oc2jtt/nvdYXBWJKeNT+yc1OCjKpR27XNQDn8lMXE
         YklQ==
X-Forwarded-Encrypted: i=1; AL+hErGEwFIUzbsVYN9LAqZm5dZdmGi44iCbxORTZi2kkpwnF+dxZZ5tgNehymscoC9Adt536KQsfClFjzw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlLGnyZaQqFxAfONRhZ3aYgj9nxEf0ro4DqR2rRnq99GnVeaRb
	h7RQqiWRDdxORpr0V1UvZwrXOCQKl93ruDB1/qjMd4bP88g5SzFOGsEAE13ngVYOiAc=
X-Gm-Gg: AZFdTZcLNyMfEv75FiMV3SEtbNQCzc4sjvG5WdBEh7hudv7Cqb21Dl2P0mnCljSMjIZ
	v2MSrjt+N4Hh6zFngV3pK6J7O00z0XyfxBZnprCuHKo6U7LYliqSiEzZJyozuwbjQ9tscWFEOzO
	usSwsJJrxY7zNDeY8F1O/21hkFjeEjmI93tfPg+hiPOvBJSEqeClgb13oE76I2t4w+SX0wZWap9
	TSlye47AoUwSazftIrVos8w+q8eBXqgVHzNXLfmEEwJPW0ixhSydECMR4WYPGrws64l/P6j1DkD
	lhp7Ohe8/AJa848ZNf7s5DRCTfKX1SkUFo6WhR1R/iQneZzIpwgn7TWtcqePg/o7BvsigtWKuwr
	jihHkRpb7cgFtG2Yh80vyFocf3gllrv8UKxOBrlon4mg1q+3WHLZk0Dw3gQO9vxo2nmJ7fpb3Cf
	1+CLjMjJyHFnNXKskPJAZorGCMJMGi2oVrg38YMgLoD/DzVAeVCEsbUg9kcIfMwssZ0b/la20ef
	DxY/GPBTU0XD6Xt/tO5y9cB3ue+igBEG7DihB4sHnzhcGh6v6cw92WyVkhpcxKV16cy4HU90hPb
	nmQd8bHPpstBcFRbt7b5VSSVBAFgzpteAWI3Fj0fdJTPh7dsshEc07GiKgm+i3E31BJNKw==
X-Received: by 2002:a05:6000:4283:b0:4ef:dfb5:d641 with SMTP id ffacd0b85a97d-4effb79715emr41995439f8f.4.1798669867143;
        Wed, 30 Dec 2026 14:31:07 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f16cdb738dsm20249956f8f.22.2026.12.30.14.31.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:31:06 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:43 +0100
Subject: [PATCH v2 08/15] clk: use __clk_set_parent() to switch parents in
 clk_change_rate()
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-clk-ccf-range-fixups-v2-8-bfa55375deb0@baylibre.com>
References: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
In-Reply-To: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 James Hogan <jhogan@kernel.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf Hansson <ulfh@kernel.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Kishon Vijay Abraham I <kishon@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 Tero Kristo <t-kristo@ti.com>, Russell King <linux@armlinux.org.uk>, 
 Chanwoo Choi <cw00.choi@samsung.com>, Jian Hu <jian.hu@amlogic.com>, 
 Yu Tu <yu.tu@amlogic.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-doc@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>, 
 stable+noautosel@kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3650; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=V9IUkH7bJBReHThLFG8aWrzrzlh4mQ32kpY4ZzDErBE=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbZIxh++ETjy568gMG8lT716kecjkbdpYpSNp/lcre
 2WxfXZIRykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACayeAXD/7BLh3/f4Zddd4BJ
 eP733DpBBn05bYMk7xd9N6YFvijYkszI8NC/YF7QwlBz0ZRpE+pi3y7W7ngUnLOtUesbvxBDp2I
 DMwA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

clk_change_rate() has its own copy of the parent switch sequence of
__clk_set_parent(). This copy has no error handling. If the hardware
refuses the switch, the framework continues as if the clock has the new
parent.

Use __clk_set_parent() in clk_change_rate(). When the clock has
set_rate_and_parent(), __clk_set_parent() can now program the rate
together with the parent.

If the hardware refuses the switch, the clock tree now keeps the old
parent, as the hardware does. clk_change_rate() still does not report
the error.

Fixes: 3fa2252b7a78 ("clk: Add set_rate_and_parent() op")
Cc: <stable+noautosel@kernel.org> # incomplete without the error report that follows
Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/clk.c | 34 +++++++++++++++++-----------------
 1 file changed, 17 insertions(+), 17 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 5f1c2a8ca3dd..4a854d00e8c4 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -2235,8 +2235,16 @@ static void __clk_set_parent_after(struct clk_core *core,
 	}
 }
 
+/*
+ * Switch a clock to a new parent. If the hardware refuses, put the tree
+ * back on the old parent.
+ *
+ * If rate_change is true, the switch is part of a rate change and
+ * core->new_rate is valid. The clock then gets its new rate together with
+ * its new parent if it has set_rate_and_parent().
+ */
 static int __clk_set_parent(struct clk_core *core, struct clk_core *parent,
-			    u8 p_index)
+			    u8 p_index, bool rate_change)
 {
 	unsigned long flags;
 	int ret = 0;
@@ -2247,7 +2255,10 @@ static int __clk_set_parent(struct clk_core *core, struct clk_core *parent,
 	trace_clk_set_parent(core, parent);
 
 	/* change clock input source */
-	if (parent && core->ops->set_parent)
+	if (parent && rate_change && core->ops->set_rate_and_parent)
+		ret = core->ops->set_rate_and_parent(core->hw, core->new_rate,
+						     parent->rate, p_index);
+	else if (parent && core->ops->set_parent)
 		ret = core->ops->set_parent(core->hw, p_index);
 
 	trace_clk_set_parent_complete(core, parent);
@@ -2484,7 +2495,6 @@ static void clk_change_rate(struct clk_core *core)
 	unsigned long old_rate;
 	unsigned long best_parent_rate = 0;
 	bool skip_set_rate = false;
-	struct clk_core *old_parent;
 	struct clk_core *parent = NULL;
 
 	old_rate = core->rate;
@@ -2506,20 +2516,10 @@ static void clk_change_rate(struct clk_core *core)
 	}
 
 	if (core->new_parent && core->new_parent != core->parent) {
-		old_parent = __clk_set_parent_before(core, core->new_parent);
-		trace_clk_set_parent(core, core->new_parent);
-
-		if (core->ops->set_rate_and_parent) {
+		__clk_set_parent(core, core->new_parent, core->new_parent_index,
+				 true);
+		if (core->ops->set_rate_and_parent)
 			skip_set_rate = true;
-			core->ops->set_rate_and_parent(core->hw, core->new_rate,
-					best_parent_rate,
-					core->new_parent_index);
-		} else if (core->ops->set_parent) {
-			core->ops->set_parent(core->hw, core->new_parent_index);
-		}
-
-		trace_clk_set_parent_complete(core, core->new_parent);
-		__clk_set_parent_after(core, core->new_parent, old_parent);
 	}
 
 	if (core->flags & CLK_OPS_PARENT_ENABLE)
@@ -3053,7 +3053,7 @@ static int clk_core_set_parent_nolock(struct clk_core *core,
 		goto runtime_put;
 
 	/* do the re-parent */
-	ret = __clk_set_parent(core, parent, p_index);
+	ret = __clk_set_parent(core, parent, p_index, false);
 
 	/* propagate rate an accuracy recalculation accordingly */
 	if (ret) {

-- 
2.53.0

