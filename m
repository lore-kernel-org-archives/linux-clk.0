Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797170811;
	b=UaARa+sLYXxzzhMuaT4l+C6W+oOfzF4U8gIL2ByJ30ENVt008HH2ZeapTPwy36qoWOee
	 lg2QGT+1NtBPmuZ5Q6rL51xu/0kW9+ODN17RU1JaFkNB8+RZ37e+klMWQ/ly18Q6/ZRtD
	 Ydt9FlnFbLlSowvlLdS7LzR9u1WGj+M5rrFdvR/hG2yavHgOs78us9DekpZ5YzPyMiugR
	 qN4/YkUy6uxLXy6rA59FRR8lVC689gXqGtqLDIMjvKnx4kf85pIMRcS1Atccgxx6bA4pT
	 UuMkW9zTkhcX+U7fQSSf+qWUyg+qiilW0u+FJ+6nQlgjrohXfgH6FECaC/H1I75tuxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797170811;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=gTuFevaMfSHMuKf1MnFMmRnN6Lkfm5eBLEVejkOaAck=;
	b=g6I1VmWLyjBUFkGqUaIQ2toBVORfJJuPt/0zt4O3EjXM9g49jbD8zGCOtWMiuq7x5HOm
	 Q9ade0aFUoZ4OGhbwfeBAqtZyv4ihCi0MwWWx90OLdmU+pPcUXSEWHVJ5ejj5dm+7bkeP
	 0+kggXloTngLKgi51n5cCdOHA8/gCfMeetnh6fZkdspMnK/SL1E4Ra2/52PbwcEsdVsYs
	 bIfnV/3p8kb+De+IOMp38mxDp2c55aB3CyAdKEpjmi4S/sqrtCvOMM7SIwhr0EkbkESdm
	 xDDkVKR1CiOhV+MYS+cduYKE69N25m6Du+SFrxMi7NXbgty9G4unG5aEOdmjyfb3GBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UjHYA8km;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 468A8606A329;
	Sun, 13 Dec 2026 14:06:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 468A8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UjHYA8km
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=gT
	uFevaMfSHMuKf1MnFMmRnN6Lkfm5eBLEVejkOaAck=; b=UjHYA8kmsNbMaK4Tqr
	U0tERiRqEFYLskdchwvw0iKrdxGmeA4+jMbIUikCRYDEHPw0nsqb/+ywNI/8cawr
	5eMozax/gtpgq13ePmCtdKy5MaemQzXbr9wvFpw7YV9/GwKxx2Ojn4id+SXMVtbm
	1rfVrxcROjxMua3OF1+txM2LM=
Received: from localhost (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wAH5yNjph5r_lHvOQ--.31596S2;
	Sun, 13 Dec 2026 22:06:28 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: andersson@kernel.org,
	sboyd@kernel.org
Cc: abelvesa@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	Yong Zhang <zy349931@163.com>
Subject: [PATCH] clk: qcom: dispcc-sm8550: do not park the MDP RCG at probe
Date: Sun, 13 Dec 2026 22:06:26 +0800
Message-ID: <20261213140626.10553-1-zy349931@163.com>
X-Mailer: git-send-email 2.56.1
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
X-CM-TRANSID:_____wAH5yNjph5r_lHvOQ--.31596S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7CFy3WFy8urWktryDWFyfWFg_yoW8Ww17pF
	W7t3Z8JFWj93WYgasrZF1rJ3yS9rWkAa4UGF9xA34jqanxGFy3Wr47KayIyFWYyF95J3yS
	vr9Fg3ykJFWkuFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pKg4TiUUUUU=
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6gQlKmsepmSCQAAA3U

disp_cc_mdss_mdp_clk_src is registered while disp_cc_sm8550_probe() is
reconfiguring DISP_CC PLL0, so the force-enable in
clk_rcg2_shared_init() cannot see the RCG turn on and logs:

  disp_cc_mdss_mdp_clk_src: RCG did not turn on

The RCG is enabled later by the display controller and works fine.  Use
clk_rcg2_shared_no_init_park_ops so registration only caches the current
configuration instead of parking the clock.

This clock is shared by the sm8550, sm8650 and sar2130p compatibles.  The
sm8450 driver already uses the same ops for its MDP RCG, where parking
at probe caused a display glitch (commit 8464e2284fec
("clk: qcom: dispcc-sm8450: Fix disp_cc_mdss_mdp_clk_src ops")).

Tested on the Xiaomi Pad 6S Pro (sm8550): the message is gone and the
display works.

This change was developed with AI assistance: the analysis, initial patch
text and the device testing were done with an AI coding assistant, and the
submitter reviewed the result and takes responsibility for it.

Signed-off-by: Yong Zhang <zy349931@163.com>
---
 drivers/clk/qcom/dispcc-sm8550.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/qcom/dispcc-sm8550.c b/drivers/clk/qcom/dispcc-sm8550.c
index 030fc7ef1..cae4643ad 100644
--- a/drivers/clk/qcom/dispcc-sm8550.c
+++ b/drivers/clk/qcom/dispcc-sm8550.c
@@ -622,7 +622,7 @@ static struct clk_rcg2 disp_cc_mdss_mdp_clk_src = {
 		.parent_data = disp_cc_parent_data_8,
 		.num_parents = ARRAY_SIZE(disp_cc_parent_data_8),
 		.flags = CLK_SET_RATE_PARENT,
-		.ops = &clk_rcg2_shared_ops,
+		.ops = &clk_rcg2_shared_no_init_park_ops,
 	},
 };
 
-- 
2.56.1

