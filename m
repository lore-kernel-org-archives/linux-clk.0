Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797021770;
	b=jcRJyL+Eha0J5HyjWTBvR+sb0hQB7XLX7cT+tEoqs5ny/HKJFWTzX3F2MsnEW9l32ZS9
	 Z8N35NAmQhupUbfMtmbl3dyuE/4iVsrx/1j/cryoVdtcOSJW51ICmohpgCahciRq9PX6i
	 qZ1Wj78zjPqqdrm4G332uwuosE92ImhIvNHiIrTJYvv8Gt3ORw4EANVx0ZQ5yWhzhdA4w
	 pA3D6R+YGpikspOd4MTqBT2d6xExMt7tyFwmT+yUfwvIjKOMRxvt2u0TF9uUe5ste/rM+
	 qYSPi5WuddvsnF76PBXufbSF2FL/u5N50RSyo7Um4yP/Z+CsxT/GpKp+on4zKDxv83g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021770;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DyPvTK4kRk8a+D/cwt4cWMyUXM6F25ws7pGkPuco7K4=;
	b=1J4gwOVifon98UiDXjR1WlOBWb4IOKEMvaZ7qAkZrW4yHatVCff2rkG9m7jeOZANVEg6
	 FNZjuRv3cWQYrRIL9/Rm6YvNBCtIkK6TFZ+oxbejwehWkMtvGrJIT0/DhvgT9NzPc0aTT
	 KIvKPccXbkxcongE+yEIbB25LenCUMZfkRfxRO4htPrSzciPJbOBfa6y6Bj2zlkWwEzjz
	 QgmaKTtFc+YJH+JwiX3N07fvNAtTPSfjGKrZ5FDKxBpSKcwe+tunGumk8fSBN1+4QsRNR
	 l5O3asSQ/ymJ5Su4HXl9GBpgs3UXhPFmDmL4Q1Hjdse01ez/Qx6vSe2bnEBkl7oe7sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nemhbx+x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46DF2606A32D
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 20:42:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nemhbx+x
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797021770;
	b=0qIovrwLaR71+q0sl8awtSNk9C4TofQq5PjifU0KHUTlMpQS+/o9ss9OPtLixzGEATRX
	 Vf4LG7ye9rjFm6NL2WHJcbszSFQiOlp7C1ZhCXvOighfQJo5/jRMymGvaERYJsugptf/R
	 ywOgxeGKETd4Du2sEVVNosmQsHE5TjuvIGun8Vx1+0VdCKJpolYrpFBXIl2dY/Rct8W32
	 AvOoWdKdkU4lPnvJ2moTE26aWmlS9z7FZA0eb0FRL2R/XUULvZoQ/qeUGQIHJmLxVuwQf
	 By0l+WCs/p4cEhkeTBueO2qXq3xZfWcyA8eYJb80U6Y/9KADC7359F5bja1OrUbOo6g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797021770;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DyPvTK4kRk8a+D/cwt4cWMyUXM6F25ws7pGkPuco7K4=;
	b=A9xwX/0L1rceVQjak3zctHAnqLZI/8w2uqGEwjd2pzMwWLRhTZ7T4xpmLg05bkBuQmgW
	 +3Npe0AlGBX/4oaWetNFdNNmlJPOrEmCNd6fgzcaUu6CvBAbl4ECtZZtPoMvJ0Me9utnm
	 RbROvT8VKt/4XO5kEIAITZxbUmqabm/K34oYZG5nTF0nPzm5ZBxCJMiBc9VURtzpvdh1h
	 er+Ng3non/dopYTyJDPDRf5o7cwDCzTjR2OLLKIn9/iP+Mjf2TrUYAiJFkgM59pOM+KIx
	 2831Aki8ALwf8VnqpdUAziCMSYMY8WdmkFfsDBt2P8AlwEiIrRmoB88Cyj02BJYFhMQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 669511F01562;
	Fri, 11 Dec 2026 20:42:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021770;
	bh=DyPvTK4kRk8a+D/cwt4cWMyUXM6F25ws7pGkPuco7K4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Nemhbx+xyUcOFMsxZTVzNLlMTZGbwQgw9mtCmJIX7M9JQApDTaoQSmMc1L0mipDmj
	 1vXYD2ZuzxHABhYFRprrbO8uAGr+O4fBIbj+Ry8miWJW9OqNEukQmZLMNzBe9PBaTD
	 gtRgAk7F+tkbAXU2cy4HOHOWcvgJMVQdWRWmnktFvmhLZ18YFkkKPVGAcQ/BNIE8vw
	 r3WnH/w6wI4ije0mJLARs7LRyAU5Tfap0DiEFOzFb6z36XcAfrSOQEGElTocmc8uSf
	 BVOf41rQLqma7rtvftSBsxr7QLPNVnfyP+pMavmABsa6mI24frhl+yrKiLRKHjklrI
	 +GBbThw9pmCzA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EB7F652A97;
	Fri, 11 Dec 2026 20:42:48 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Fri, 11 Dec 2026 21:41:52 +0100
Subject: [PATCH RFC/RFT 09/11] clk: meson: pll: add optional prepare_lock
 callback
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
Message-Id: <20261211-aml_pll_clock-v1-9-2c8087f6b0f1@aliel.fr>
References: <20261211-aml_pll_clock-v1-0-2c8087f6b0f1@aliel.fr>
In-Reply-To: <20261211-aml_pll_clock-v1-0-2c8087f6b0f1@aliel.fr>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jian Hu <jian.hu@amlogic.com>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1724;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=2WmGD0/nXa5h5F1f2+4MTFPl81+130niOVBUZm9Q/F4=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7ZMgtOzI5+v2Rml6C2NePLnH4f65QfKtz7P2nD0Wqfka
 pYM0QULO0pZGMS4GGTFFFn651qeeHf56Jmve9RTYOawMoEMYeDiFICJ3MplZNi8v3NxJ7tese2a
 o2w9zokcv9L9EvPMGfbrd934zxTrLcvwP2+9LB8X79r/TcXbhCSW/Mg4UWjxzCWfQ32nx8WFktu
 E+AE=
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


