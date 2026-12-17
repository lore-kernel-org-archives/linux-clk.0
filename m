Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797531858;
	b=oK0v7LMPSk9XQsBtqzzYUBeqQzD/6zNsb5i4Mms3ghXJagitSxQDm8qydHvyKJOkrFei
	 Q1XKQfIOsLFcv5fmSoKd4BNcNpPHUUEQZEHLSgqOiLA6V3zbtcG1+ZYIgbSD9zW1HJ0Ua
	 ZE0Hjcflk/Bktpi5CvCTEFuNuQF26IJoyWVq2nlEVgEENUh7In9b8YaWevdb/sI6Dgo/Q
	 WrD+Z1MPuj/s3CYIZyyaqIHCCfcAa7ror7qY06mKqnFan/sSgDwFHSTG6CHLZz+McusnE
	 p5sg/504ajsYGZSywpKzWtFthhABbpr0e7SVBqCJw1axJ2WHZW7Q09ulEKJGlG04Lew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531858;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eMxJ+ZMXq/DTlatyJRO6CPIkVkpmdBbiiF9qbOXjlnM=;
	b=rNqfd+UgCJfnPC8I9pIbudI9pSlTKxTAw5TF9qgQqdZ14eN1aSUjmrUcMcc8fS9suuEO
	 d44zBfSn5FsDquRUUdIZrDq0TjqaxiRlaYVi2tXIsiVbuRa4T9ZoWHS4BGUoHl8IgxOHx
	 DZGN3oUZizWp+jmr1swZ/k/+0gfSoLMHsIS8YfpGHhd5qyitqQT07IuhPb6cBfrJjpV0T
	 JkDQkxMF/lNBzXekRm78ulBeqdpHbLYqkbVWm0bp/NCPyiWuy0rxub/7p8dgDLy8bQDzm
	 SpfXuIlc681x8xNdIwWyOZN9YBPieNwDplLZOMLJU8nOafRjMEb7Wm36iq179vkp+Ww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mgdCuodB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB0C1606A682;
	Thu, 17 Dec 2026 18:24:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mgdCuodB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797531858;
	b=yMaf8JiZr0Bar74Yieh11michyYB+BtCiy1E5GaYDbVtngiIFByxZvNMbuW9LMKGAZ35
	 AzmcNj5bYaIbg6VKQtSitzgFBw2AoKLo4ePtm8G/iRBJ/HHOAXhqBkm9XDe/TCOecBtDg
	 bs1pmZTzSUs1OuZvLULYrdrriZAnWoKMQB17Xh9ZTOCVadtKXlJ9F8Rw7UolD6qW9AsVF
	 dxj0D8pgxKSmuYC0VFqNbZR5+loRysK07sz3hRQUMlwweIxYeq+fMAHIZsmdc8dNKXfx0
	 zeyczEJJHAAdrTrj6hCms0D2TaQPItWBEtTWBKI8K2L0Bnz7KsCszHtlr6aiWoakM7g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797531858;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eMxJ+ZMXq/DTlatyJRO6CPIkVkpmdBbiiF9qbOXjlnM=;
	b=GNnefwNE68ahoVVxgBd7voOyojiu4dg8yj0XZQfmkPLlbAfbh52ZYzuO9R+VYEQ5+HJX
	 HyYw8GgRGm9Cb1kW8Jt1cO1TVtxnmjsc1u6F3Xiqek83KTeu63z84qUD6yryfI/oy1d4a
	 ps1fE+v/MccsDbNJ0zHLxhXjbXALYWtNf0NE/WVNjnYq4qitmQrfmrk5CssVqRdbJGnnL
	 4mzMiCxoWfH1PmZm9Ap8vMriVM6F9TQn8ju/T1nRem0cFX+xiCdi2Zwy/ladz5ezTnR1s
	 01zvjAjhr3tg119ZQ/b9j6dW0pH25DpiBjwrO2v3LpD+eGFUHShPbCIwuuooba+Acuw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A2A981F000DA;
	Thu, 17 Dec 2026 18:24:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531858;
	bh=eMxJ+ZMXq/DTlatyJRO6CPIkVkpmdBbiiF9qbOXjlnM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mgdCuodBtpiM2jkOBlBpXWFXuJGc/TfQFYFOQgccY0ELtWtORuBMLFcCJDUqcDVni
	 On3OV3IbNV+kWpnHi+OKBQ+5PXZazeqkKx/4dNQAR5iq4UTGKslVRDI/KUnBVkXknn
	 YlKEpMWQh3antsN/0PAmfWQeY50hX1K1ekfBuvaU1FXuargr3vrsVXzrHjroT15YyT
	 wP3B9JBEOouPzTINbr0lU2qgor96A1y4nCiVsc0dZ7KBJLwTmLtVqCHeShaOciBeRz
	 TCy30jPqNG/rjJCOB6bfRDf4QMrXRijIieYweQjx41btZE4uf6UGD3HghvIJx7Ea4p
	 tbE+pcqzvYObw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 33878411E7;
	Thu, 17 Dec 2026 18:24:17 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Thu, 17 Dec 2026 19:23:55 +0100
Subject: [PATCH RFT v3 06/11] clk: meson: gxbb: enable rate setting for
 vid_pll_div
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
Message-Id: <20261217-aml_pll_clock-v3-6-a4a73d5a8d9a@aliel.fr>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1633;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=kpHeoGq3FPpBPN9SyvA8my8ncudyme5z/TQSDpVjR+8=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7aKxom3V+91fDZyOOB5YdOPjTPfSR1+uH1rfk774TXik
 22+3uGe2lHKwiDGxSArpsjSP9fyxLvLR8983aOeAjOHlQlkCAMXpwBMhCGI4X94XY/3KZ6N7ufe
 zrjCui6bec087Uezbq+8fzH/mWr7CcalDH9lDOccuRXrpOctXLBJ+UTNtC734AnGqz95nLW7cY/
 VdwcTAA==
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Reply-To: linux-kernel-dev@aliel.fr
Content-Transfer-Encoding: 7bit

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

Now that `meson_vid_pll_div_ops` supports rate configuration, switch
`gxbb_vid_pll_div` from read-only to read-write clock operations.

Add the `preset` bitfield definition in `HHI_VID_PLL_CLK_DIV` and drop
`CLK_SET_RATE_PARENT` so the video PLL divider can adjust its ratio
independently of its parent clock.

Add CLK_OPS_PARENT_ENABLE and CLK_SET_RATE_GATE to make sure vid_pll is
disabled and its "hdmi_pll" parent is enabled.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/clk/meson/gxbb.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
index 10ffcbb72b2b..cd3bc460e042 100644
--- a/drivers/clk/meson/gxbb.c
+++ b/drivers/clk/meson/gxbb.c
@@ -1969,6 +1969,11 @@ static struct clk_regmap gxbb_vid_pll_div = {
 			.shift   = 0,
 			.width   = 15,
 		},
+		.preset = {
+			.reg_off = HHI_VID_PLL_CLK_DIV,
+			.shift   = 15,
+			.width   = 1,
+		},
 		.sel = {
 			.reg_off = HHI_VID_PLL_CLK_DIV,
 			.shift   = 16,
@@ -1977,7 +1982,7 @@ static struct clk_regmap gxbb_vid_pll_div = {
 	},
 	.hw.init = &(struct clk_init_data) {
 		.name = "vid_pll_div",
-		.ops = &meson_vid_pll_div_ro_ops,
+		.ops = &meson_vid_pll_div_ops,
 		.parent_data = &(const struct clk_parent_data) {
 			/*
 			 * Note:
@@ -1990,7 +1995,8 @@ static struct clk_regmap gxbb_vid_pll_div = {
 			.index = -1,
 		},
 		.num_parents = 1,
-		.flags = CLK_SET_RATE_PARENT | CLK_GET_RATE_NOCACHE,
+		.flags = CLK_GET_RATE_NOCACHE | CLK_OPS_PARENT_ENABLE |
+			 CLK_SET_RATE_GATE,
 	},
 };
 

-- 
2.56.1


