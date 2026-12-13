Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182266;
	b=jqKwZBgGwyjHU8mrVp7kh1aLPHinyEEQEKDBor9GVOBW+CA7B4rBgB0fsvuIuyBtclOn
	 B1Bq01Efy/6PvK97+WXJaRInnZ502vhY60sMyWxoXmXZL9WiD8GGr1dda6Fd44OckTyyN
	 bFgdV/+qJHzqbD5Q5bU8xIe/6NEc1gF5C8nZGXxjc0jbguO6j4JD0i7nqxNS6HK0YqxZ9
	 5WJpdl/2M4nmpyrdULE1OHF4PpYZIqc0ug7nChbw/0wWomPzkzhgP4FsEnvA+UpJaqe3x
	 n6p08vW4V2UtNAqXqg9DpF69qKJBeB2M+NAbJnLOHQNxIRthM66PIQyRW1PtkBFRG/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182266;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=aAXNPzlVXjG0l11TI9uAy5AHSSt/4H/mFL3Wg8o8Ggc=;
	b=Vfpgh5b16XtylhsceooPL4RJOWngWX44m+Sp0/giDT7Ggejt7B6bDovzrcC1EBdTLte4
	 lfahnAKOoebfvjQvDVd/sRJBFi7+xOVef89BfMREDFUAew3+YxqtvfyCfl0chStg+fz1f
	 agsBRY+UcyyKrKAxX3kn61V3hzR71zt/9qywZhDU11hhVkfUKH9SYPzABqCyEQ5xyH0xs
	 LA7bwdG9NQaqYnH15iAK1k4Fa02xY0CX+WtyUZTga/OteyHw9N9rzRVq5CFyQs3MQ1Rjh
	 KqoCTzhvwy1qmfUGS3oSmpwoCJkBe4rtSy0qLv7/iOsFKsfooYnceZvawkAgrao3vGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hZRl6wwT;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70E2A606A6A3;
	Sun, 13 Dec 2026 17:17:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70E2A606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hZRl6wwT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=aA
	XNPzlVXjG0l11TI9uAy5AHSSt/4H/mFL3Wg8o8Ggc=; b=hZRl6wwTq10hEqloMi
	s2L7iVmu16R2DRS44LLjjbqbDeBEh0Ec+XVXsZLjG6Bki8CEznRykVkcmoThKCiu
	G/aBiSrIc11l54gECmkl+fjKfyFuhGTSAY6uxie7GJdXVi0+Ot5yaGH7dQKomGEO
	el5D++pwSv2UugBzUqsAdAX9I=
Received: from localhost (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3NzIX0x5rSeezOA--.41796S2;
	Mon, 14 Dec 2026 01:17:12 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: andersson@kernel.org,
	sboyd@kernel.org
Cc: abelvesa@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	Yong Zhang <zy349931@163.com>
Subject: [PATCH v2] clk: qcom: dispcc-sm8550: do not park the MDP RCG at probe
Date: Mon, 14 Dec 2026 01:17:10 +0800
Message-ID: <20261213171710.26080-1-zy349931@163.com>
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
X-CM-TRANSID:_____wD3NzIX0x5rSeezOA--.41796S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7WF4xJr43uFW7Wr1UWFy5XFb_yoW8AFyxpF
	W7t3Z8CFWj93WYgasrZF1rW3yrKrWkCayUGFnxu34qqanxCFy3Gr47Ka1IkFWYvF95J3yS
	vryqgrWkJFZ5u3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zE_HUDUUUUU=
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6hhdYmse0xgbAAAA3o

disp_cc_sm8550_probe() configures PLL0 with
clk_lucid_ole_pll_configure(), which leaves it in standby when the PLL
was not already enabled.  disp_cc_mdss_mdp_clk_src still selects that
PLL, so the force-enable in clk_rcg2_shared_init() cannot see the RCG
turn on and logs:

  disp_cc_mdss_mdp_clk_src: RCG did not turn on

The RCG is enabled later by the display controller and works fine.  Use
clk_rcg2_shared_no_init_park_ops so registration only caches the current
configuration instead of parking the clock.

This clock is shared by the sm8550, sm8650 and sar2130p compatibles.  The
sm8450 driver already uses the same ops for its MDP RCG (commit
8464e2284fec), where parking at probe caused a display glitch.

Fixes: 01a0a6cc8cfd ("clk: qcom: Park shared RCGs upon registration")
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

