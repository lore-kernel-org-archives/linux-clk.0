Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797344960;
	b=aCH1z71FoBU7UnjaprxKZALTqvdoiT6NZ8xzts7OXHCbHlTBt5DTv+dVMB9Olo7XVVSn
	 Pk9iCYuBx1isVyHHCqy11B7ZeDyZS86t0Ac9R4VmJWACEizb53Okp5cyi6WligKd1htGm
	 AQm38nwgYm5iKulq5FRqfZtN7HYxOJPSBiRRsrBs+svZWEcWJxCJ7X2BTn4rJ5oDKMFsm
	 AjIMEtZ/aKY5PdR1Wia+v3w500A4PifWpPEMTtCKXX1vy5bnL/9b+9YHYoj93bTQNOk45
	 s9zyAjp1Ht5+1K0d91Dmq+OD6IPcJMv5Sss4/JdntliZMZTNDFTNWqAfub3/Je8SO2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344960;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=ENDYX6LlDBKzPpzdiZLC3439R5D4IcsWot4Dk8Ty0Ww=;
	b=FNa5X2iXWJ4DTF3k2yIvIfkAOwDLek86TO0nvq7eGZwL0uXKNZ/Wp4EvCKSeAOUVRKNo
	 /fzUitzgQxrFeR0TMHAo2dW1XBDZa04ZnEjn3GZcwPh4WLruxahpvSBj0IRtHzdRhXoEZ
	 ePDRTUaVKY2tnMS+RkYMtR3JnEsjb5hetE1WJxeiyRoE4bypVLkqXVArWlaRPcXDllEz7
	 WFrVE/H68Ruqcenv8nZdeY2atqoCSyaLXaZhlqWdF0PmnwlllDeDohSvZqkwQc3jBAjUy
	 LSZgJuiT8UTHgskzjh+/96RpRqFa8bJC/Ysb6I2JYJKZ2iPvxAW6mFStIYz9Id3Xu0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SzlWvznO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F8C606A31D;
	Tue, 15 Dec 2026 14:29:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SzlWvznO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797344960;
	b=NIjYe782Cad2P4lVkUYOoE0FoBv6o/wU7DOkuxDEqj70Ek2JOMFX6PxVQ55cKS3itUhv
	 +WtJHOQ+enCBXsH8WCN2woUFNu1062880+/A/mHgNT+aXRplME/1KVFvcdWK0NbDLW3rK
	 +EffTnx06DnDkzO8JrWAZgQRq7O/ikEx9QqMrYbS7NjBWKFgJNIWqm7fD+3CufWWX2Wd8
	 wO4WiTrDNC29AVBE2/LwPS+xlVz8KW6imrDIwJjaWHv29m53Jw+zpZRhzjPz8HwFwaOYL
	 Da/qDi6agcDxSoPWwxb3elI+Eh7CFazGX2Wp0jHq4b3qV0+2LXA40KZ8UC+MhM7BLWw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797344960;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=ENDYX6LlDBKzPpzdiZLC3439R5D4IcsWot4Dk8Ty0Ww=;
	b=1jNVnZlIxlJ+TQa2Z5tDoFnZjQWb9OKgaj9Dor+GV+pAOF4LxrmWlqOEnsyDUaSQ5zUR
	 9vNOtz8twg0BEHwRklAvjFZRSqzEZlslgNX3ynRJOJG20kDAiIehPhgQPlNC8CaIOrgWK
	 wJlYp1snDsMSwb02XwgZHbXzL3V8+drQyONmqPK8BMl8rDgFREYzNlLI0oD/Nb+Ly/peN
	 JvP+LaBRVOVs6M4UFPmwlH9cyY2guZ++6XWn0KjEGPIGU87o53K6TPASykAA2AO2xz2Y3
	 lQsls1fs2bAd9MpVOiX6BVQ8WJwLomC5U0koVrxI3YHRjTCy/PTCVL0LGCNhgUipxiw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 63CD31F01564;
	Tue, 15 Dec 2026 14:29:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797344959;
	bh=ENDYX6LlDBKzPpzdiZLC3439R5D4IcsWot4Dk8Ty0Ww=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=SzlWvznOTIIjR7AHGDxPID7a7GIFQxWsH6TonVjx9+FIA6q+5uxXf2wRs6rSgBiJ/
	 QKTjwsPM5YiRi5ip7tUiVuYAZjp+OgqutxN1zFJny3346z/19kTtGcCBzvhq8s/SP+
	 CNaG1UDjNT0j4VHa3V1OI95iCDaNAqzuS8+HXInqpkOVJHE1xiwzkMGTVxsY54jtBO
	 PfYyRaDcm6AxXPH8aucftH5RMc5HfxpvCO/e6YALwnYKzJrQe0wCdXpincrXk5PVYY
	 Z7bcE7L+jQ1MbCtGMfHNtx8wv0tRN3EORIKSnUJKEmvk3cA7XoHD6i0hte1THsIbt8
	 NPLPQT9599Ysw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B873C54157;
	Tue, 15 Dec 2026 14:29:18 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 14:29:17 +0000
Subject: [PATCH v4] clk: mvebu: ap-cpu: fix missing clk_put() in
 ap_cpu_clock_probe()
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
Message-Id: <20261215-apcpu-clk-v4-1-ad083315be06@gmail.com>
X-B4-Tracking: v=1; b=H4sIAL1OIWsC/yXM0QpAMBSA4VfRubayhZZXkYs5Dg5ibUhp7264/
 Orvv8GTY/JQJTc4OtnztkbkaQI4mnUgwV00qEyVUslCGIv2ELjMAnWudCezlnoDsbeOer6+V93
 89kc7Ee7vAEJ4AF6BawNtAAAA
X-Change-ID: 20261215-apcpu-clk-c8428d10befa
To: sboyd@kernel.org, bmasney@redhat.com
Cc: grandmaster@al2klimov.de, jbrunet@baylibre.com, andrew@lunn.ch, 
 sebastian.hesselbarth@gmail.com, linux-clk@vger.kernel.org, 
 gregory.clement@bootlin.com, linux-arm-kernel@lists.infradead.org, 
 vulab@iscas.ac.cn, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797344957; l=2880;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=FSZAJdl54QXdKP0X/sKXlldG3RLyW9U2hgA+TceRl/Y=;
 b=lx7X/tzr3efCkNGu4ffq4Y64Zfgbp7C3Hnc6D+vy0au565o7Ebu4tcVNAzElaerICNxDAoIlK
 3MEAmq0ELehCxrnmvhMUamNgnL1DKv9cpfwlFBw/T78p4b1kbiw5rug
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Wentao Liang <vulab@iscas.ac.cn>

The function ap_cpu_clock_probe() calls of_clk_get() to obtain a
reference to the parent clock for each CPU cluster, but it never
releases it with clk_put().  The returned clk is used only to read
the parent's name via __clk_get_name(), and the reference is leaked
on every successful cluster initialization as well as on the error
path when devm_clk_hw_register() fails.

Rather than adding clk_put() calls, replace the of_clk_get() +
__clk_get_name() pattern with of_clk_get_parent_name(), which is
the intended API for this use case and handles the reference
counting internally.  This matches the pattern already used by the
sibling drivers clk-cpu.c and clk-corediv.c.

Fixes: f756e362d938 ("clk: mvebu: add CPU clock driver for Armada 7K/8K")
Signed-off-by: Wentao Liang <vulab@iscas.ac.cn>
Reviewed-by: Brian Masney <bmasney@redhat.com>
[Suyuan Wang: rebased on next-20261211, no functional change]
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
Brian asked for a version that applies upstream on 29 June, and I have
not seen one since, so I am sending it. Wentao is still the author.

v4: Rebase on next-20261211. The code change is the same as in v3, so I
    kept Brian's Reviewed-by.
v3: Replace incorrect Fixes tag.
v2: Replace of_clk_get() + __clk_get_name() with of_clk_get_parent_name()
    as suggested by Brian Masney, instead of adding clk_put() calls.

v3: https://lore.kernel.org/all/20260617014126.1716291-1-vulab@iscas.ac.cn/

Alexander Klimov sent a clk_put() version of the same fix in May:
https://lore.kernel.org/all/20260526184105.18962-1-grandmaster@al2klimov.de/

Compile tested on arm64 (W=1). I don't have the hardware.
---
 drivers/clk/mvebu/ap-cpu-clk.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/drivers/clk/mvebu/ap-cpu-clk.c b/drivers/clk/mvebu/ap-cpu-clk.c
index 467ecbb1a84f..ab7dd2e5ae54 100644
--- a/drivers/clk/mvebu/ap-cpu-clk.c
+++ b/drivers/clk/mvebu/ap-cpu-clk.c
@@ -287,7 +287,6 @@ static int ap_cpu_clock_probe(struct platform_device *pdev)
 		char *clk_name = "cpu-cluster-0";
 		struct clk_init_data init = {};
 		const char *parent_name;
-		struct clk *parent;
 		u64 cpu;
 
 		cpu = of_get_cpu_hwid(dn, 0);
@@ -303,13 +302,12 @@ static int ap_cpu_clock_probe(struct platform_device *pdev)
 		if (ap_cpu_data->hws[cluster_index])
 			continue;
 
-		parent = of_clk_get(np, cluster_index);
-		if (IS_ERR(parent)) {
-			dev_err(dev, "Could not get the clock parent\n");
+		parent_name = of_clk_get_parent_name(np, cluster_index);
+		if (!parent_name) {
+			dev_err(dev, "Could not get the clock parent name\n");
 			of_node_put(dn);
 			return -EINVAL;
 		}
-		parent_name =  __clk_get_name(parent);
 		clk_name[12] += cluster_index;
 		ap_cpu_clk[cluster_index].clk_name =
 			ap_cp_unique_name(dev, np->parent, clk_name);




