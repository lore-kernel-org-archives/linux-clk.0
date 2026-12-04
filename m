Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796377543;
	b=lIeSXXCkvTrH/crmnZ0rrnvUZnmDVnSovblE4YXMvFT5lJXxTWQYJHDgfD30/doQZ62D
	 0F2mALQLDDp8ldod8GSmhVgNVX89bX9hxYafqHeWPaLMBJKFw7BcAFe/nERhdRt3ZAW08
	 haZ0iMYxktG1xZPhwhfBrWi5QDSAjM++IW/PXgcR76FOMmbQXyS9BN6uusQ95hs6f0Gtf
	 D/r8YUIQaxLZnezQl8Z4MCVozq4WuLvzUBMwMmlHTBZa2muJuuN11q8O8XGaQNBqzN1lJ
	 d+1szV8hGJJ/sMTJ67CMTJqsSSGL19bsZzs/5xR27oebtXKHG95bWjDQ8v/uTPPbpww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796377543;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=sXhEkv4c8qENgJiTewatF4XFIaBX94SzworjfwH0cDo=;
	b=ky3QRecGqjLg9P2iwopTrTbzUozKcmFHH1hNx88f2cf688s9ml9uKFcjTZO77MHoFyIe
	 tRUVdeDqXYlf78+JQuAoZgFckmtbr939tivkJgXUegIB3y/ZxrWjUWTk1/tqNiE+rDL0p
	 lUXocqa5b7ZYOJUQS3TYHzLhsHB4z6xSYfYUh3zsjRAroYR+WoGjl34TJAZH/Dr3E9hlQ
	 gPexVbLRpPuYWWSBFlfYc0SIgRu5Yw6gt31SDOuJ6Rgd5aLy1zuJvX3dcZOZ2Hku7ZU7I
	 41IONLnNJ4rBb8AHOCD04tphQZq+WXTTNpKQMVSgVAg2QLoUGX9WDMuK3KW+gCqnipw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kVraa6nI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71D16606A322;
	Fri,  4 Dec 2026 09:45:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kVraa6nI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 312861F000CE;
	Fri,  4 Dec 2026 09:45:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796377543;
	bh=sXhEkv4c8qENgJiTewatF4XFIaBX94SzworjfwH0cDo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kVraa6nIAXRDnx9bSl+3OaPY3KLdrwZRlgsxYH5fjixIld6/fkhHRDr2vekfZQkra
	 ycPNDiEWEHjeTDCfNCM4ubm9waksOLai3E0FpAjy3aD3p2F0qrm0uMBX5DXl4EhIBc
	 KRRHERYgUlQ+fK5EX9jiwGGcQ1d3DFARdnGlA3rfiGqlbPTOrDXBia/CzFzn+COtOx
	 i8/Own3KBh5SGgdNxLrTGx6oxf4I/wa8gaLVwgqJywQ2/+EA168sQjNMcS74ZpBcQ9
	 3Z0egLTDQE9daXVNIeNncJCBn8xCyLVqB+y7CGhI5Jx2u45l5ko5wbxrj3Ceu6pei8
	 MtFXrBgph3nBA==
From: Claudiu Beznea <claudiu.beznea@kernel.org>
To: geert+renesas@glider.be,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com
Cc: claudiu.beznea@tuxon.dev,
	linux-renesas-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
Subject: [PATCH v2 2/2] clk: renesas: rzg2l-cpg: Skip resets and MSTOP restore on s2idle resume
Date: Fri,  4 Dec 2026 11:45:32 +0200
Message-ID: <20261204094532.1052522-3-claudiu.beznea@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204094532.1052522-1-claudiu.beznea@kernel.org>
References: <20261204094532.1052522-1-claudiu.beznea@kernel.org>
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

From: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

When the system is not suspended via firmware (e.g. s2idle), the CPG is
not powered off and its registers, including the reset and MSTOP
settings, are preserved. There is no need to de-assert the critical
resets and re-initialize the MSTOP settings on resume in that case.

Skip these steps when resuming from a suspend that did not go through
the firmware.

Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---

Changes in v2:
- updated the patch description

 drivers/clk/renesas/rzg2l-cpg.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/clk/renesas/rzg2l-cpg.c b/drivers/clk/renesas/rzg2l-cpg.c
index 49cdb205fcc0..66398e9a38f3 100644
--- a/drivers/clk/renesas/rzg2l-cpg.c
+++ b/drivers/clk/renesas/rzg2l-cpg.c
@@ -31,6 +31,7 @@
 #include <linux/reset-controller.h>
 #include <linux/slab.h>
 #include <linux/string_choices.h>
+#include <linux/suspend.h>
 #include <linux/units.h>
 
 #include <dt-bindings/clock/renesas-cpg-mssr.h>
@@ -2699,6 +2700,9 @@ static int rzg2l_cpg_resume(struct device *dev)
 	struct rzg2l_cpg_priv *priv = dev_get_drvdata(dev);
 	int ret;
 
+	if (!pm_suspend_via_firmware())
+		return 0;
+
 	ret = rzg2l_cpg_deassert_crit_resets(&priv->rcdev, priv->info);
 	if (ret)
 		return ret;
-- 
2.43.0

