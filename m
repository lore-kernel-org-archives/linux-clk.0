Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797108357;
	b=wm8qoFstbBh7HCFGPU21now2mG2xfpnF39sD/T+Ma1+FztJYYZSNNinTR25ak7CM3iFG
	 ZWcb5sUn3LQQ0xfDMzvuaaDA+ICvwl7CAUw7lF33AEfQbAixuXjCqEHpkM7et+wTRWbF/
	 hZua0LNcGgTJ3/dEa7XLGYTe8v9Bs8r5LQ2VvJaKkfErylNEVoJwBCWe3zLNxlbUKFZ2N
	 DrM0IpLFgju6WYxzxhpOZ2DBQpNGIfnXmdQ2UjLi2eaOrjWv6wAegx5DBeYcRI3PIAAEF
	 3TrKIncIKSmy/p++WIT7/1KDe9ZsLwuPy05BDAFtpaZcvNzVwHDuXadbxD61+iuTRJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797108357;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DyPvTK4kRk8a+D/cwt4cWMyUXM6F25ws7pGkPuco7K4=;
	b=faPSvUZf4Lk6O4/5g9z3MVJemv59lK3TOCQ6KEH1/fwvFu8FlF8zc/XYoJJnL6SGQ/XL
	 +eLv88ofR1DSXMYRl0B8wZwjOVnr6pEwzxd+nuEMnzCxjw2nsBpx7uomaMfYPbvhZYWJN
	 XpMoZ9LVeJZUCfdmmHGt1XRHExR1yGQ1EAlhBxo1Eg+WJcs6OQX3sPlj9tHyK4+mkaSiT
	 DXN8Mwzq/ejO4NUGYHfF/I2GoGL2aF61urXHKi2i5UUfp02k8+9Zr8qhGlkFeS69vqVu0
	 5yslyIj2R7lGSp18a658RPm/Fn46wLZJy+F9b9EclcTsErJShaCpThdve7MeDJ4ifOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L0Vj1Pkc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB662606A68A;
	Sat, 12 Dec 2026 20:45:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L0Vj1Pkc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797108357;
	b=eYOEsjAWcxzUqXktACCyssj3xZMlyH25eHhwhl8NRc7l6i/h5I2pYfXKpzcD7hpzMh66
	 5amkIayrp8MLP79HluI2nX1mOVn+u6w5E0Qkxz3EY0ROuP2ccAdoYZZuIs89+cf3a1Ii+
	 Ro/uUbeAYLvDnwyeLEMrsqwIJmRaT5+3wvwVjqzvfV9inuekB/D4Q4VjXihAvuvItNd5z
	 CXZ80c6xPLlgexCggzQRvez2LdeCi3s+GzP1gQvIOygxgZh+bNKg6llhzgduI+odtaJ9J
	 70u29/F0sT0Lod9iupKBm2lFO0VsviXBof1KNCI9TlO26HBTsjDqu1dCKseG1MoivZA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797108357;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DyPvTK4kRk8a+D/cwt4cWMyUXM6F25ws7pGkPuco7K4=;
	b=ggbKcvjkC7JLXtwD3Kdd1QXBCfcvLP4cdau+j14OY+SCg1wEQufKp9/Sekd5J0f2tzHn
	 GjsyalB0+0y90ykBvAbO4wL/8wtNIMbz5PvojKforCyCz1V7x5wLn2ZIks07ADpzWZJdR
	 7fz21vK4YpbOEL8tyGQNU73reqkzHg18y8vwlNf+aVE4XyHr6Ep2X7g7drVKPH5DmBcl/
	 ClsLUgyPnZi05RgWoDAI1nwyHyksrQMcYXLeFoP8bQ2D8z12/q3ul348Rr4teGgS8xwRd
	 jhIo8nGzTztMscvUcTtGk9jqvFAn4x1+uPQSo0oYy0pz7F5dgVdAM4hdfLhN6W+cbpg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C9B3F1F01579;
	Sat, 12 Dec 2026 20:45:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797108357;
	bh=DyPvTK4kRk8a+D/cwt4cWMyUXM6F25ws7pGkPuco7K4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=L0Vj1Pkctra5E19Ds3IWnwVx0oL+nUaC/mmcKqrXA98WfNwPlje/quhAavNZmhUSw
	 QPj5bRRHbtzPDMbONGZJxbMTeQTHoaHKY5f0rzT9npdG47eMCw2J1V2j4QzV/sXo2C
	 XPI3mJcP/vyjN0zSXbHe40v3Gc7CmHGUmCMaut2zV6lzY1jOG3jPPYrai+TKeBqqgg
	 sYiBYQuydwVkWRDQtzDaCu677UHV0UIWBWlAeDZkY/mkSoCmRGJcnDVKZgxv/NV5xV
	 /5nZU9pizXDBJ4vLxwZNvBaFO4iStLL/OXgx+En/tyJ8guXdZCp7ETRrCvt6ZHXMo0
	 ETF6aTuC1qKXg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 05D5853094;
	Sat, 12 Dec 2026 20:45:55 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Sat, 12 Dec 2026 21:45:06 +0100
Subject: [PATCH RFC/RFT v2 09/18] clk: meson: pll: add optional
 prepare_lock callback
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
Message-Id: <20261212-aml_pll_clock-v2-9-e23b60e8a3d8@aliel.fr>
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
In-Reply-To: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jian Hu <jian.hu@amlogic.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1724;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=2WmGD0/nXa5h5F1f2+4MTFPl81+130niOVBUZm9Q/F4=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bspuJbl13PnNc5/u7D6uI9X3cozFJXPZX8KW9G8pEdN
 Y0CPqVRHaUsDGJcDLJiiiz9cy1PvLt89MzXPeopMHNYmUCGMHBxCsBErk1jZPh9Z4enkbIXA+My
 4cdWQnsbbiR0XnrgXLOD+9TehtWvIx4wMvTY8LRN5rzE7WeUrvldzHWXw8Iln/mUagzuihbPu+c
 iwgAA
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Reply-To: linux-kernel-dev@aliel.fr
Content-Transfer-Encoding: 7bit

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

Some PLLs, such as the HDMI PLL on G12A, require adjusting analog loop
parameters (e.g. CNTL3 to CNTL6) dynamically depending on the computed
multiplier (m) and fractional (frac) values before locking the PLL.

Add an optional prepare_lock() callback to struct meson_clk_pll_data,
invoked in meson_clk_pll_set_rate() right after programming m, n and
frac, and before enabling/locking the PLL.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/clk/meson/clk-pll.c | 3 +++
 drivers/clk/meson/clk-pll.h | 4 ++++
 2 files changed, 7 insertions(+)

diff --git a/drivers/clk/meson/clk-pll.c b/drivers/clk/meson/clk-pll.c
index 27baf9d23fed..425a63026b7b 100644
--- a/drivers/clk/meson/clk-pll.c
+++ b/drivers/clk/meson/clk-pll.c
@@ -496,6 +496,9 @@ static int __meson_clk_pll_set_rate(struct clk_hw *hw, unsigned long rate,
 			meson_parm_write(clk->map, &pll->frac_mode, !!frac);
 	}
 
+	if (pll->prepare_lock)
+		pll->prepare_lock(clk, m, frac);
+
 	/* If the pll is stopped, bail out now */
 	if (!enabled)
 		return 0;
diff --git a/drivers/clk/meson/clk-pll.h b/drivers/clk/meson/clk-pll.h
index c8ca0a037413..1d5127c764ca 100644
--- a/drivers/clk/meson/clk-pll.h
+++ b/drivers/clk/meson/clk-pll.h
@@ -10,6 +10,7 @@
 #include <linux/clk-provider.h>
 #include <linux/regmap.h>
 #include "parm.h"
+#include "clk-regmap.h"
 
 struct pll_mult_range {
 	unsigned int	min;
@@ -35,6 +36,9 @@ struct meson_clk_pll_data {
 	const struct pll_mult_range *range;
 	unsigned int frac_max;
 	u8 flags;
+
+	void (*prepare_lock)(struct clk_regmap *clk, unsigned int m,
+			     unsigned int frac);
 };
 
 extern const struct clk_ops meson_clk_pll_ro_ops;

-- 
2.56.1


