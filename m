Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662566;
	b=OfD9yjt6HAQWyrNpYn2mdkZPXkYtBdtPnO8sceVAHG/8UlLVTbp6NnUyvcBIgNieuLnX
	 G73O3S6MQ2gj51rOL17k2HREAciuSF2nviSonytjNJqT2mQWZczazqM4aH71T44wINJaf
	 anSJSAOMlU0CDb9X2/tWIm8umM5XdrgqYhh9coYj5oUH/ISEWzA0XWcL930AOyG4rL8Qa
	 UMtQ0Oiq76z1F9B1MTwGqyt4EJB3KHU5C4DsZxkocxio9tTMTGNe5K3ySkOTlth2PTSJj
	 85fiTtotIbMUgiB6f4wW3l6pP+krIWyZ0r+LufWmatzLj6PM6SN+7LTdyLOAM6igCqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=JZJElW6bvH9cCjsyi8m3eCHaB3fYKEyEB3VOmwogQQE=;
	b=nP+MR/Yuj48/lqLYgcB/HSUuNpNPtYA/70VpzOgaPnmRGjoO0q3PQzNBem0ASH6M20x+
	 3oMyWwvM4K8eesZUfnyFIEU5bFU343vnFx/i8VYKJsaj0zXwOHfe6CQsm4VrgsmL3Y9SE
	 HthVklGtzieQH3fkifi8Jik2Un4l/HWf20vriVPRv6Zq99i315FNsyB0TcI+7oSJeQ1Xy
	 EUY5sqF00iQw0MleU792VQdM4RHVQ+Y2v23JdKtWtJD01SyEixQpzSYqlaJUxjddPcdFm
	 8OGngJ/Nl9/9jMzyUvGSuqNM8cOjleUqMPz5XZwtJvchpFtqLqx9HMyGtY2NcRZN+6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OyRpvwNb;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D53CC606A330
	for <linux-clk@vger.kernel.org>; Mon,  7 Dec 2026 16:56:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D53CC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OyRpvwNb
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso2481163f8f.2
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 08:56:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662564; x=1797267364; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JZJElW6bvH9cCjsyi8m3eCHaB3fYKEyEB3VOmwogQQE=;
        b=OyRpvwNbkrUD4gmrIKGDXexhbLjIU5BYyWxvivQdsYOBNtrc9wHNJwVEVL3yx6Ws3J
         bDk6uEd3Esap3DMf82MP9ugGsbgoM+Vak8S9D7tAMb337w8Ffengh+ynppFOMfBY97VC
         XI3Z9b/zVA7FqL+dvuzSnH/qfsGB8vyYiCvQAhoF2NzvyDyFXeOiKDdAXhycz3ioGV/T
         jI0TaomnOMPLv+8OVwT/CZk/60QkoQDs9ejqKft3cli6Tn/uRDd58/RRPt8eUvx97jEX
         YiQ2q/zRbC9L8LN5Jd0T78dhbRGxQZx5x/ymG5IcmEvkB2XoMffULK6hULgOWNtaEwRL
         iA0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662564; x=1797267364;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JZJElW6bvH9cCjsyi8m3eCHaB3fYKEyEB3VOmwogQQE=;
        b=C7LnG23G10l6nw4IU3W7Y77YoGwZ2yABg+YJxWyoEAkb5ntAt2y5Nn50luWUP6+Haj
         MLYNSGQ8EQbPsOEEHFZsVDY7eamTe0fosjNmPE6Ez5E0Xyiv99a82g5ewdSzZth8OZMF
         U+ndHILg9B55Au7ggZ9LOVwwPzTiMl1DMrCgzzk/IWI9p4TMvKutouBjJ5fY+XfMXVmm
         6F7juwjsNymhLQtD7WeitqwBX2mj3evMYpyNIarfZ3AsF9vzGmd0Xb9JLqYQcxA9vvVD
         G+h+GjuGO6ZFoO1vd5rWRcBfZfCvBs6PozowlwJs7oPpBdAO9usGa+SufLpWEU2LAL8v
         oXoQ==
X-Gm-Message-State: AB4q+uH4zkOMtQrJNxjwHT89zy10uFN+ijol//TO3qMvLu73ByabZz5U
	QVF66hU3rd2dfUstfxUiPktmc+hPXxFtG7JV3lzbS87yc1QSUhFWnFfETLWTl1XG
X-Gm-Gg: AZFdTZdwS/gFKdunRvOqdo0CoBh5oJ9U9oEfGrxEHwhmlCrSjJSmJRtIHhH3Ydc3eYS
	U2WgigXX4VHpLDRcxZP7bO4aEtGaO4ICKspcjkiGMr8kTxmjochF1KIegNK2YG0W0PugS8zP1yY
	PBsMeuHlSdSqTW7hfjRVwnVVrJ6zIfh0KOJO7yGeZ+xqLaJierxCSvshmJ9/X/M2kMOnI5KSPOG
	nQGTVYXlO1NO01W1KH6HsgyfXoH+rYZ/E7g5L/83xPbdzUr23fNh0idf74Nn8+xKkPWENVpwiHu
	YEVFpESwbQLEQY1DGuNUnHX8PE+wBI+5UVh0IhV9CZWHlU65K8bMnbQhTU/lLk5HFEdMF77EdLs
	qAjefLzIvoVDK5PYT8stVfCYQBx+/YuCVd9tUOAAoLovznwE4jA5BVjBS+TNDgAKPG1FVsU5HKh
	pRKRxq/2nuNPFNin0uYhchQFrIDq4BJIrqNzopMJZX9obwKy/TOpcT8S9drTuHaQ8Agq+571Rzs
	p6xLlPDJVm4ZknbnZnw4BixXZ15npOOf7KJBmFv2f282HpJOG5Ae/bOsabJ23EJZHFRa9L2LN+5
	RBVKCcS/lkUZmUMbzvdkwKO44Zg0AouGRi9IcG/Yd2IwWc6viXcLPH5GdfQu4hhynql7M7VY
X-Received: by 2002:a05:6000:2997:20b0:49d:1ce3:1849 with SMTP id ffacd0b85a97d-4d1e974e4c6mr16105017f8f.21.1796662564199;
        Mon, 07 Dec 2026 08:56:04 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.56.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:03 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:55:50 +0300
Subject: [PATCH 02/19] clk: mediatek: clk-mux: Add ops for HWV muxes
 without FENC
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
Message-Id: <20261207-clk-mt6895-v1-2-50b3bea13c96@gmail.com>
References: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
In-Reply-To: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, Lee Jones <lee@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 mfd@lists.linux.dev, devicetree@vger.kernel.org
X-Mailer: b4 0.15.2

The MT6895 topckgen has muxes whose gate is voted through the hardware
voter, like on MT8196, but no FENC status to tell when the clock is
actually running.

Add mtk_mux_gate_hwv_clr_set_upd_ops for them. Enabling waits for DONE
and then for the pdn bit in the mux register to clear, which is the
real state of the gate, like the CON0 enable bit for the HWV PLLs; on
MT6895 it clears within 0.5 us of the write, and DONE is back after
about 2 us. Disabling is the same as for the FENC muxes.

Unlike the HWV PLL ops, enable does not poll the SET readback first:
the pdn bit is the real state and is checked last anyway. If another
master already keeps the mux running, pdn is already clear and enable
returns once DONE is set, before this vote may have been processed; no
register tells when it has been, and the vendor driver, which does poll
the readback, returns at the same point.

Unlike for the HWV PLLs, enable does not wait for the previous
transaction: on MT6895 a second vote written about 1 us into a running
one, for the same bit, another mux in the same register or another
register, always ended up in the requested state.

The new macro does not set CLK_SET_RATE_PARENT by default, like the
FENC variant: these muxes are fed from dividers of PLLs shared with the
rest of the SoC.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/clk-mux.c | 35 +++++++++++++++++++++++++++++++++++
 drivers/clk/mediatek/clk-mux.h | 34 ++++++++++++++++++++++++++++++++++
 2 files changed, 69 insertions(+)

diff --git a/drivers/clk/mediatek/clk-mux.c b/drivers/clk/mediatek/clk-mux.c
index 5f4b07e7c757..5e322af4c000 100644
--- a/drivers/clk/mediatek/clk-mux.c
+++ b/drivers/clk/mediatek/clk-mux.c
@@ -20,6 +20,7 @@
 #include "clk-mux.h"
 
 #define MTK_WAIT_FENC_DONE_US	30
+#define MTK_WAIT_PDN_DONE_US	30
 
 struct mtk_clk_mux {
 	struct clk_hw hw;
@@ -144,6 +145,28 @@ static int mtk_clk_mux_hwv_fenc_enable(struct clk_hw *hw)
 	return ret;
 }
 
+static int mtk_clk_mux_hwv_enable(struct clk_hw *hw)
+{
+	struct mtk_clk_mux *mux = to_mtk_clk_mux(hw);
+	u32 val;
+	int ret;
+
+	regmap_write(mux->regmap_hwv, mux->data->hwv_set_ofs,
+		     BIT(mux->data->gate_shift));
+
+	ret = regmap_read_poll_timeout_atomic(mux->regmap_hwv,
+					      mux->data->hwv_sta_ofs, val,
+					      val & BIT(mux->data->gate_shift),
+					      0, MTK_WAIT_HWV_DONE_US);
+	if (ret)
+		return ret;
+
+	return regmap_read_poll_timeout_atomic(mux->regmap,
+					       mux->data->mux_ofs, val,
+					       !(val & BIT(mux->data->gate_shift)),
+					       1, MTK_WAIT_PDN_DONE_US);
+}
+
 static void mtk_clk_mux_hwv_disable(struct clk_hw *hw)
 {
 	struct mtk_clk_mux *mux = to_mtk_clk_mux(hw);
@@ -230,6 +253,8 @@ static bool mtk_clk_mux_uses_hwv(const struct clk_ops *ops)
 {
 	if (ops == &mtk_mux_gate_hwv_fenc_clr_set_upd_ops)
 		return true;
+	if (ops == &mtk_mux_gate_hwv_clr_set_upd_ops)
+		return true;
 
 	return false;
 }
@@ -271,6 +296,16 @@ const struct clk_ops mtk_mux_gate_hwv_fenc_clr_set_upd_ops = {
 };
 EXPORT_SYMBOL_GPL(mtk_mux_gate_hwv_fenc_clr_set_upd_ops);
 
+const struct clk_ops mtk_mux_gate_hwv_clr_set_upd_ops = {
+	.enable = mtk_clk_mux_hwv_enable,
+	.disable = mtk_clk_mux_hwv_disable,
+	.is_enabled = mtk_clk_mux_is_enabled,
+	.get_parent = mtk_clk_mux_get_parent,
+	.set_parent = mtk_clk_mux_set_parent_setclr_lock,
+	.determine_rate = mtk_clk_mux_determine_rate,
+};
+EXPORT_SYMBOL_GPL(mtk_mux_gate_hwv_clr_set_upd_ops);
+
 static struct clk_hw *mtk_clk_register_mux(struct device *dev,
 					   const struct mtk_mux *mux,
 					   struct regmap *regmap,
diff --git a/drivers/clk/mediatek/clk-mux.h b/drivers/clk/mediatek/clk-mux.h
index 1a9baf306b4a..53f5fdb2ae47 100644
--- a/drivers/clk/mediatek/clk-mux.h
+++ b/drivers/clk/mediatek/clk-mux.h
@@ -85,6 +85,7 @@ extern const struct clk_ops mtk_mux_clr_set_upd_ops;
 extern const struct clk_ops mtk_mux_gate_clr_set_upd_ops;
 extern const struct clk_ops mtk_mux_gate_fenc_clr_set_upd_ops;
 extern const struct clk_ops mtk_mux_gate_hwv_fenc_clr_set_upd_ops;
+extern const struct clk_ops mtk_mux_gate_hwv_clr_set_upd_ops;
 
 #define MUX_GATE_CLR_SET_UPD_FLAGS(_id, _name, _parents, _mux_ofs,	\
 			_mux_set_ofs, _mux_clr_ofs, _shift, _width,	\
@@ -168,6 +169,39 @@ extern const struct clk_ops mtk_mux_gate_hwv_fenc_clr_set_upd_ops;
 				_shift, _width, _gate, _upd_ofs, _upd,			\
 				_fenc_sta_mon_ofs, _fenc, 0)
 
+#define MUX_GATE_HWV_CLR_SET_UPD_FLAGS(_id, _name, _parents,				\
+				_mux_ofs, _mux_set_ofs, _mux_clr_ofs,			\
+				_hwv_sta_ofs, _hwv_set_ofs, _hwv_clr_ofs,		\
+				_shift, _width, _gate, _upd_ofs, _upd,			\
+				_flags) {						\
+			.id = _id,							\
+			.name = _name,							\
+			.mux_ofs = _mux_ofs,						\
+			.set_ofs = _mux_set_ofs,					\
+			.clr_ofs = _mux_clr_ofs,					\
+			.hwv_sta_ofs = _hwv_sta_ofs,					\
+			.hwv_set_ofs = _hwv_set_ofs,					\
+			.hwv_clr_ofs = _hwv_clr_ofs,					\
+			.upd_ofs = _upd_ofs,						\
+			.mux_shift = _shift,						\
+			.mux_width = _width,						\
+			.gate_shift = _gate,						\
+			.upd_shift = _upd,						\
+			.parent_names = _parents,					\
+			.num_parents = ARRAY_SIZE(_parents),				\
+			.flags =  _flags,						\
+			.ops = &mtk_mux_gate_hwv_clr_set_upd_ops,			\
+		}
+
+#define MUX_GATE_HWV_CLR_SET_UPD(_id, _name, _parents,					\
+				_mux_ofs, _mux_set_ofs, _mux_clr_ofs,			\
+				_hwv_sta_ofs, _hwv_set_ofs, _hwv_clr_ofs,		\
+				_shift, _width, _gate, _upd_ofs, _upd)			\
+			MUX_GATE_HWV_CLR_SET_UPD_FLAGS(_id, _name, _parents,		\
+				_mux_ofs, _mux_set_ofs, _mux_clr_ofs,			\
+				_hwv_sta_ofs, _hwv_set_ofs, _hwv_clr_ofs,		\
+				_shift, _width, _gate, _upd_ofs, _upd, 0)
+
 #define MUX_GATE_FENC_CLR_SET_UPD_FLAGS(_id, _name, _parents, _paridx,		\
 			_num_parents, _mux_ofs, _mux_set_ofs, _mux_clr_ofs,	\
 			_shift, _width, _gate, _upd_ofs, _upd,			\

-- 
2.56.1

