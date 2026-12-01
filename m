Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133740;
	b=TBGmzqYzLpsxRO8QL86V6H7o6XFRrIJZgieq/ICoO1Wd7JJ9BkD1xd8keIW39/M9z3cd
	 Jvih9BLUQNt8YcFsbmsxqWpyVRs4IdOmcRG3+ZMP/WAW9vbZmMMUHL/qAjnxHDqJjwaDl
	 pnFlrKrpQ4phYDoTPYAoNV+Osz8zmpOObH2f/Er9qsKEtndLEHpi4M/v9b3UOJ+vfkVrs
	 VKyy26xNxEPlAtTj254CPLOFYZ3f3xpVgEme3WrNU55dfZHMajS8G4Cba3C4v+rBIdS7E
	 0jUCjtJUCjDyXfqO8kcvT9HaHvmtCHjlE/PydP+ftF81n+zgeBcRMG7SXReay/H+LHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133740;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=LMfWu7+GHy57K7WG5BHCgjZTv72GWLJ2a1JL+ztMfzE=;
	b=PY+nBKGlSzc/0jORpupiHpqeenC6rDG3yzXgLDCG/vlIGJBCVUCQPq/Nrl7y5Yp1gF5Y
	 A6QxnWOMtA9I8eezgIMZfkNH5uOljF6Ifcx4lFmmqnVqK1ivry90EP84nSmmfXyUgF2N+
	 CSPeMUn9PXLjKP3O5kRYHP8jSR1/BCoSuNmyUKHga1MCUFlRKKMK7DNvNZ23c8FE2BCp9
	 zZgtRlW5L4H4sGwgLUS+N/kjmfljiXIKNPqCGxY2GiRZzHE80kmrXrLck2p41CIhPGufH
	 ar7u6dMIzFZ1F5+galAnNvTee+6mS8I8V7DKcBcg3pyvVyimipmEqFdT1bVyS5EATgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b="UAgv9d/h";
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C460606A331;
	Tue,  1 Dec 2026 14:02:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C460606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=UAgv9d/h
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56b0815f7;
	Tue, 1 Dec 2026 22:02:13 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: geert+renesas@glider.be,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com
Cc: p.zabel@pengutronix.de,
	niklas.soderlund+renesas@ragnatech.se,
	linux-renesas-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	biju.das.jz@bp.renesas.com,
	prabhakar.mahadev-lad.rj@bp.renesas.com
Subject: [PATCH 3/3] clk: renesas: rzv2h: Fix potential stale power-domain provider
Date: Tue,  1 Dec 2026 22:02:09 +0800
Message-Id: <20261201140209.3318099-4-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201140209.3318099-1-202300460064@mail.sdu.edu.cn>
References: <20261201140209.3318099-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa231e9c57803a2kunmb1509dbc487bf6
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZQx1PVkpMHhpOQx1DH00fTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=UAgv9d/hgv7A6yHimENcXothyeYeUtbAwWoeb96sUma/9GRNA7FZQ5Ua8UFFP9PVr+2wz+zmq7C2zwm/QEBwTJcjkMQhxu7uyof5nsMzZ22eEbmIj9MuZQDgw8E7p9McdEa/kXaMhykw0tXwTUsTH9XPigkyfVUXfErveMqFuxA=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=LMfWu7+GHy57K7WG5BHCgjZTv72GWLJ2a1JL+ztMfzE=;
	h=date:mime-version:subject:message-id:from;

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

A later probe failure removes the clock domain and releases its managed
storage, but leaves the OF power-domain provider registered. A
subsequent lookup can therefore return a freed domain.

Withdraw the provider before the existing managed domain cleanup runs.

Fixes: dd22e5621749 ("clk: renesas: Add family-specific clock driver for RZ/V2H(P)")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/clk/renesas/rzv2h-cpg.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/renesas/rzv2h-cpg.c b/drivers/clk/renesas/rzv2h-cpg.c
index 656cee9c7b64..535056d87242 100644
--- a/drivers/clk/renesas/rzv2h-cpg.c
+++ b/drivers/clk/renesas/rzv2h-cpg.c
@@ -1510,6 +1510,11 @@ static void rzv2h_cpg_detach_dev(struct generic_pm_domain *unused, struct device
 		pm_clk_destroy(dev);
 }
 
+static void rzv2h_cpg_genpd_del_provider(void *data)
+{
+	of_genpd_del_provider(data);
+}
+
 static void rzv2h_cpg_genpd_remove_simple(void *data)
 {
 	pm_genpd_remove(data);
@@ -1539,7 +1544,11 @@ static int __init rzv2h_cpg_add_pm_domains(struct rzv2h_cpg_priv *priv)
 	if (ret)
 		return ret;
 
-	return of_genpd_add_provider_simple(np, &pd->genpd);
+	ret = of_genpd_add_provider_simple(np, &pd->genpd);
+	if (ret)
+		return ret;
+
+	return devm_add_action_or_reset(dev, rzv2h_cpg_genpd_del_provider, np);
 }
 
 static int __init rzv2h_cpg_probe(struct platform_device *pdev)
