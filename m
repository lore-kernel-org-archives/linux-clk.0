Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797531860;
	b=Xp5r/A+qcCBZNMMTdDvyzUbT7JimPEkZe+jqkf9/18kcfSyJB5SRGSEH2+m4pexofNpp
	 uGaps2ahqA4euXf9Z4Huh2T06lKLPoD8i07oT5YPvtqYxfQj7KpM/DHhyE7otMN6xLfBW
	 K9v8iIlZ6ot12KWWK565+cRh4Id91xxFS9ZweCf+SQEKzPaXGK3tuZKEB/xrzx0OWzCp0
	 ly0jbHqq2Y9K+Jvp1ruAF5NDCT5V6IU0d8Acc34rbhSgLILN2vrnH0auUZGyBK2UaPWNh
	 thyrq6NkuEa3v4Z+XcxKdRq7UksRUANeQSgdHNbgaHKJxe3jaCOcdC+6nD0pII49bpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531860;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tJz79u4qE5edDz21+lkbjI3vyRjFyqyw4Lhgi0aAebY=;
	b=Hy5fR4fe6cqly5H/JDcD/7NlUGq1zC5GJtbPUKYonb+ChgLNip+Mr4Mn2nnxb1I0Mk/n
	 vXPLlDHLxJjdLrT4kpoCyU4L6dU9zP8WpTaOZnEIFlWskIvhYqVGFZsakS1Dd0m4mqTsq
	 8mG/AI7E+CgwIlySxDOPTFjrdK86PVgoiGoBnGSsN0/86NlxvewJWydvZPFa+VhVr1jlp
	 E6+tIQtG7YN/y1JrV+O04X/fd2fPK6ARuKMRAFkHcKlcHWROmZfLIsbdJYMzHJxRJEIXj
	 l7p9Zbt0uMxk06ZtzFXDpuQby5tZ23ouFdmiG8Fd5C7Xa2u3qTM6wEUPI20Ozl/OSBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c6i0+63U;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD9B3606A6AB;
	Thu, 17 Dec 2026 18:24:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c6i0+63U
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797531860;
	b=WNW7Vnv4I7CBA9EajD5QRA212tlVoPaR8MA3Ft54znt6G+uni7CuVQttiM/wMK9XcDWW
	 3/e3M4yWhqnrCvBOSVl3F7uF1KmO2yJN8YoRJyjzCcm+CiXOFdEe1nTshrEvi8QREz56v
	 mvoap/st3zBrFBitzl9/cWv1eh0+D8Lad/XatHbiy6xq73+Xa5qJ6syBi8E5xqIRMksjF
	 0/A+oq8NtYL+EutWS/to1ZW9TZ6yyJ6Pd6z86IcP+2WUSMhN/mITqjoUPnbBwSPJtVVgf
	 SCQ6HXdUqjw494FMxWjaZ9jR+MsYSqBPMBg/2/CrJy6zGK5WiKXpdYARfgGyYQUm/Sw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797531860;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tJz79u4qE5edDz21+lkbjI3vyRjFyqyw4Lhgi0aAebY=;
	b=kpFGcZClna/qyIS6y6Q+ADe6+3lZsMTXEbO1sH+AD6T4b/gALrbg/vg51PcRdKsb/+6M
	 IkZD24P9IW9XxqgX3/XJ/H1Pwfkyii7mleT8PMrOLqt6TXkycnv7BxtEFZgIqZjFEHyna
	 XwQucccX3iwR3X9+PUPy+AeT5tQSfzssiz/c8SlgboOxrJka1W199fXD7SCfOBN8gLvPA
	 qamgJTR/pg/vWaiD39QpwHditgUxsYsHqixOnVnp9HXtRJ41pA3SmV6RmZind+26uSz93
	 xRCcKEgjXNaiB0t+2pgtp1EGX8tH3vfTOdUNFKY46IOJOs8MKFJDLTDrfE+56XYxIrw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1CDA91F008B5;
	Thu, 17 Dec 2026 18:24:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531860;
	bh=tJz79u4qE5edDz21+lkbjI3vyRjFyqyw4Lhgi0aAebY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=c6i0+63UzdNlaDLiKbGpN4NMfY5l5ZZYwcp8X4HaQ6nKdR7rrtC1b3H+L6/jUpndR
	 rHbQqGuTltGIGlVTinl9Os4ahoMonHat5nRCjH2hV4VnWCxmd87mRp8oYiEDpmWe/w
	 U2MFV0f6pHd9H60znd2Qv4UB6BJJbkd3Vui6/+UFRkriWvJzippb5puD7E9ewrHAOX
	 fMG5Iy0pYbNCnWK5f07MPqoF3+1+T3nABZBTFA2JW5wt8RibrROnA643LL1lb4eRQq
	 xwuNtXIVJWA2WwdETA3drcMS4Lo0AsCZl11irrghQmkajtWBiXBMEX8qBHjoZa9Q7p
	 nh7Elv1ejHxpQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A10A3411EE;
	Thu, 17 Dec 2026 18:24:17 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Thu, 17 Dec 2026 19:23:57 +0100
Subject: [PATCH RFT v3 08/11] clk: meson: gxbb: only expose vid_pll input 4
 for vclk2_sel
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
Message-Id: <20261217-aml_pll_clock-v3-8-a4a73d5a8d9a@aliel.fr>
References: <20261217-aml_pll_clock-v3-0-a4a73d5a8d9a@aliel.fr>
In-Reply-To: <20261217-aml_pll_clock-v3-0-a4a73d5a8d9a@aliel.fr>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jian Hu <jian.hu@amlogic.com>
Cc: Lucas Tanure <tanure@linux.com>, linux-amlogic@lists.infradead.org, 
 linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Ronald Claveau <linux-kernel-dev@aliel.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2207;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=C9i/4oyh0KUDMvQ8DIMHgeDecMS+mQp2YT1cFIT1mKQ=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7aKxilvob31nUs1G54azJwiryXkcsti78HiDNkbompHz
 BSXPF/RUcrCIMbFICumyNI/1/LEu8tHz3zdo54CM4eVCWQIAxenAEykMYnhr6zH+rLG1ise1jUT
 ff5b3j7w1lQ28svj3ieCh3TPVYWlvWdk2BPc86rXpP27plCqaPtJ+V3CeR8OsqubZ+73Frwt8jy
 CFQA=
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Reply-To: linux-kernel-dev@aliel.fr
Content-Transfer-Encoding: 7bit

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

On GXBB/GXL/GXM, the vclk_sel and vclk2_sel muxes expose vid_pll on two
inputs: index 0 and index 4. The parent array currently lists
gxbb_vid_pll.hw at both positions. Since clk_set_parent() resolves the
requested parent by looking up its clk_hw in that array, it always
matches index 0 and the input at index 4 can never be selected through
the clock framework.

As a consequence, the meson DRM driver has to bypass the CCF and write
the mux field of HHI_VIID_CLK_CNTL directly to select index 4 for
vclk2 on these SoCs, while G12A uses index 0 and could already go
through clk_set_parent().

Describe input 4 as the only vid_pll parent of vclk2_sel so
clk_set_parent(vid_pll) reproduces it.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/clk/meson/gxbb.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
index cd3bc460e042..ae459a0badae 100644
--- a/drivers/clk/meson/gxbb.c
+++ b/drivers/clk/meson/gxbb.c
@@ -2077,11 +2077,24 @@ static struct clk_regmap gxbb_vclk_sel = {
 	},
 };
 
+static const struct clk_hw *gxbb_vclk2_parents[] = {
+	&gxbb_fclk_div4.hw,	/* hw value 1 */
+	&gxbb_fclk_div3.hw,	/* 2 */
+	&gxbb_fclk_div5.hw,	/* 3 */
+	&gxbb_vid_pll.hw,	/* 4 */
+	&gxbb_fclk_div7.hw,	/* 5 */
+	&gxbb_mpll1.hw,		/* 6 */
+};
+
+/* Input 0 is a duplicate of vid_pll (input 4), leave it out */
+static u32 gxbb_vclk2_parents_val_table[] = { 1, 2, 3, 4, 5, 6 };
+
 static struct clk_regmap gxbb_vclk2_sel = {
 	.data = &(struct clk_regmap_mux_data){
 		.offset = HHI_VIID_CLK_CNTL,
 		.mask = 0x7,
 		.shift = 16,
+		.table = gxbb_vclk2_parents_val_table,
 	},
 	.hw.init = &(struct clk_init_data){
 		.name = "vclk2_sel",
@@ -2091,8 +2104,8 @@ static struct clk_regmap gxbb_vclk2_sel = {
 		 * vid_pll, fclk_div4, fclk_div3, fclk_div5,
 		 * vid_pll, fclk_div7, mp1
 		 */
-		.parent_hws = gxbb_vclk_parents,
-		.num_parents = ARRAY_SIZE(gxbb_vclk_parents),
+		.parent_hws = gxbb_vclk2_parents,
+		.num_parents = ARRAY_SIZE(gxbb_vclk2_parents),
 		.flags = CLK_SET_RATE_NO_REPARENT | CLK_GET_RATE_NOCACHE,
 	},
 };

-- 
2.56.1


