Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383566;
	b=EoZthmMqqeZua4D0gfI8Gsq/oCwEinEK9x7vBppthL9Ka5PVdjEoOOhdWUGQViR5hzs+
	 hoaXP3Gpx6LqDZDNcbc9YD4SrVppPei5QCMPlootL0NZqVEOwD2u/2yX51PmT1l0nttzd
	 pBev/PcmK6hklllsXFVQpOd6v6dEKZ8S20QK24iYNOc5DkywEW+CNXr1z85N/b2M18US5
	 fwak1m8IuOL2SAlRHTQiMRMQFNi79ZzxNo6kRPGHE14yG4ggMpU0srcYikxyLh9JPJvBj
	 hxKlOkwfGEWWjXTGTQJeT117ikBk09NcDQa8efPCakNz7zQVwjKj3CFchbOzJVK5BIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=TtUkuWeF7SKW2aXTftl3fo5bJ6DzRPLRJtMyrbnbizI=;
	b=VR3CQ8mz7DYANlNU8cVAd68h+N0enkDHvW+9bZN37uBNzI2wqCOH5j1iO8A1FLeF6vF6
	 XvZQXn2gNNoM7wMHXKHm7PT3By8t/TY09XMQnfRWoWAbpdTgT71FUNLIVcB0B/xSoeuvN
	 1glOMjM6E/+TOMSMGZgKNv/04bP76+VP2WMOwssBdvcJNMwHUQRq8ha+Q0S5d8Y0A25yY
	 SDmuxgKcxYimXsjWvAWCtmP8wqt+mIDUE4gwt6a8VMaS4uZFvzK7noNZI2Ynf8gkU1pCu
	 QKknocNw1LVnIXyIJJAaCKaWQp7h4lAFPppS8txkxcNJ9Fdm/l5Jt3qTU4fkQX2kI4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ljjAV0UZ;
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80036606A686
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 01:12:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80036606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ljjAV0UZ
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-502576c8b06so618815fac.3
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 17:12:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383565; x=1797988365; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TtUkuWeF7SKW2aXTftl3fo5bJ6DzRPLRJtMyrbnbizI=;
        b=ljjAV0UZK6H0g63SDumWfAQerNejd5E2AOrO6kWkwX+Rq746lsSKjqzXPbDcfNBj71
         H4tf1gHNJft1bMX78vGqmtW90LT4y7qHbfqZq1QCNj7titX6vWTchnLgJ2feurtS7Pci
         iv1hOUls+lFRYIF+2QGn2QxaJ3svLi+CcCRFsCbe9iqajhOdF/lx/GDaBz2fm8CsN/uY
         HgEZd2CYxKRyuQqZCEjGCT8kd7YHFdal/MKNSEANrNXAAPz/hvC6ilJ7o/tyNhQIKOHG
         p/O5R1bnBY26NawsrNoIjwBgEg4glPvIr9Er4cd64EFc40WwWZs1ycGQPZXiE2tKcTRQ
         ILhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383565; x=1797988365;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TtUkuWeF7SKW2aXTftl3fo5bJ6DzRPLRJtMyrbnbizI=;
        b=bgdddSTxi2OBe48thugy3JJu4VDiyBs/Sh45d4JwxS89Qs0ifIFz6qMoTKW9I+7yUb
         BUyBCeHYy+gmi7+FvTlxnhjAQeXkN+PER9WvLeymSn9lIeh+krPRm81mLAoKFdReLbQY
         +6DR51LQz0rE2aqf4wjNCslcnQaeONPu4ZVZAtq5/VOFLOhPHmR1qvIjTIEqQkSrYzE1
         Dy1vuQMAtc5e8jLlYjFSSefBpQKSWYe82829+VDpsxCobzq+oEzbUT85wsKs/cQ0F6/t
         Te6bTcYgUtsf/lFa0LKs7PXsroCIUuqfznqcNPUm5hpgsPPQNBw0anSB1OPEPtkLE+Fy
         W6lg==
X-Gm-Message-State: AB4q+uEIvCJn+9S1V6/OWxoTs8anqipYDVaWZfA/KCR+WF0whfWgjgpj
	FRqHvhr/UD4IQr34QjZ3091Od6KnO5q1SAmBKcvVLwki0S6j5vQsUJ4D
X-Gm-Gg: AZFdTZclXwCf2jg70MGIo64D4xtmfsDgUr2SbnpuxYl1y0YcEHCj2N3e9iC255UbmGH
	N+8YUAu1MPxKPAFV4D4vzoK76+u/SidSRN44q3F81dVzSI+T6dBMNon7TLJFn3cjqR7+xr5CxQh
	ClOGmf9qZL3pA2WEgigBKdEjbwojrb8wkdkM6zmU87b+PbXYllXviO0LcjDcawKw+yWNRcmRwkr
	Y+xWryTMcmQbR6HoPIuF8Ckwnq0U3xcbH1JUNgXKmVu/+Eh+WIFTy17g12bgYtnI7RAtqjE8dnI
	R++wZFUXiOYlCClpScTug0pDWHM4RBnnSXpx3R5Su+VKtyb2FZDqYLMJjJysdjBAXjT6qW+PNtH
	f0X7+NiBRiJ5gOWxAQv1VSTOcajvSUPILh+1BAtva4Ifb+Rdt54+jyPNmO0g9FLscEGkoHTXPkm
	eG+wsSB/zxeaO/T0I14+5M2jekszHpMWHa0PHt/rJk77OueQwDqzFMfq/SaMWT06FkC/5j4+fIz
	wGfqiXxVBOxz4fae1F5B+WzGi/1is3ltLBSbmriai65JIG9dumHXXtjzL01yuBALfJtQM3qUPTs
	MnJJMEsvZ0mz7eTi+aOLr2aSr7TuipmvH9L0kKcpNo30cqJ87ZuaYhjob3tTz2RkjbIDc0WraMZ
	9RNXUpMseH5aPlOrkq/uMc4lAZeoeJEnKSkrkSzz7WU4QaMrWNcWY6xf712iOp/vRVAzsFqB9uV
	xduYRxotbmQxcxlugbc8qQcYhi2QiF5F/eZ2+hiThuWwiUujjxfsPB6uZUIx54fGdnEyAN3YwhH
	3M=
X-Received: by 2002:a4a:e907:0:b0:71c:5dc6:e375 with SMTP id 006d021491bc7-71ff1a5eb8dmr508682eaf.16.1797383565414;
        Tue, 15 Dec 2026 17:12:45 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:44 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:21 -0700
Subject: [PATCH v4 10/20] clk: mediatek: Restore the bypassed mux parent
 only for its clock change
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
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-10-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Chen-Yu Tsai <wenst@chromium.org>, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org
X-Mailer: b4 0.17-dev

If a peer vetoes a clock change before the mux notifier runs, the
abort handler can select parent zero or a parent saved for an earlier
change. A nested change can also overwrite the saved parent while the
mux is on its temporary bypass clock.

Reserve the saved parent for the change that selected bypass, after
checking that the current parent can be restored. Ignore completions
that do not own that reservation. Report a failed restore without
stopping the remaining completion callbacks.

Fixes: b66add7a74e8 ("clk: mediatek: mux: add clk notifier functions")
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>
Cc: Chen-Yu Tsai <wenst@chromium.org>
Cc: Miles Chen <miles.chen@mediatek.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-mediatek@lists.infradead.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/clk/mediatek/clk-mux.c | 23 +++++++++++++++++------
 drivers/clk/mediatek/clk-mux.h |  2 ++
 2 files changed, 19 insertions(+), 6 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mux.c b/drivers/clk/mediatek/clk-mux.c
index 5f4b07e7c757..a1a49a835213 100644
--- a/drivers/clk/mediatek/clk-mux.c
+++ b/drivers/clk/mediatek/clk-mux.c
@@ -414,20 +414,31 @@ static int mtk_clk_mux_notifier_cb(struct notifier_block *nb,
 	struct clk_notifier_data *data = _data;
 	struct clk_hw *hw = __clk_get_hw(data->clk);
 	struct mtk_mux_nb *mux_nb = to_mtk_mux_nb(nb);
-	int ret = 0;
+	u8 index;
+	int ret;
 
 	switch (event) {
 	case PRE_RATE_CHANGE:
-		mux_nb->original_index = mux_nb->ops->get_parent(hw);
+		index = mux_nb->ops->get_parent(hw);
+		if (index >= clk_hw_get_num_parents(hw) ||
+		    !clk_notifier_prepare(&mux_nb->guard, data))
+			return NOTIFY_BAD;
+		mux_nb->original_index = index;
 		ret = mux_nb->ops->set_parent(hw, mux_nb->bypass_index);
-		break;
+		return notifier_from_errno(ret);
 	case POST_RATE_CHANGE:
 	case ABORT_RATE_CHANGE:
+		if (!clk_notifier_complete(&mux_nb->guard, data))
+			return NOTIFY_DONE;
+
 		ret = mux_nb->ops->set_parent(hw, mux_nb->original_index);
-		break;
+		if (ret)
+			pr_err_ratelimited("%s: failed to restore clock parent: %d\n",
+					   clk_hw_get_name(hw), ret);
+		return NOTIFY_OK;
+	default:
+		return NOTIFY_DONE;
 	}
-
-	return notifier_from_errno(ret);
 }
 
 int devm_mtk_clk_mux_notifier_register(struct device *dev, struct clk *clk,
diff --git a/drivers/clk/mediatek/clk-mux.h b/drivers/clk/mediatek/clk-mux.h
index 1a9baf306b4a..e50f0c2e7c8d 100644
--- a/drivers/clk/mediatek/clk-mux.h
+++ b/drivers/clk/mediatek/clk-mux.h
@@ -7,6 +7,7 @@
 #ifndef __DRV_CLK_MTK_MUX_H
 #define __DRV_CLK_MTK_MUX_H
 
+#include <linux/clk.h>
 #include <linux/notifier.h>
 #include <linux/spinlock.h>
 #include <linux/types.h>
@@ -221,6 +222,7 @@ void mtk_clk_unregister_muxes(const struct mtk_mux *muxes, int num,
 
 struct mtk_mux_nb {
 	struct notifier_block	nb;
+	struct clk_notifier_guard guard;
 	const struct clk_ops	*ops;
 
 	u8	bypass_index;	/* Which parent to temporarily use */

-- 
2.53.0

