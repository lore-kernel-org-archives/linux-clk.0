Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797243389;
	b=p7fdXF5ZrT4oTNMIRbGNY+2QbQgnBWb2vCk8kFxbD/Rzu4yN3Ai9slm8BO5kAFd0PRT5
	 xSfqovParuoI96VrHcqC9Z9YvCLxg9HTkLeXnjxFExPAaS2Dv3tIrQ97DN4z97YJfaHsw
	 I80x9BmWYmhCJP/94cx92gC23gyjnuAt1CMQvIjTSl5ECZacj776d264FQi0GlxQIOuTM
	 ftnBqj5oLV7zSccpTyzfCmZ5zkD1e6SQr19m9l48aXWb4BluQlCP5ju//yruFPR9b7pct
	 k9rr3g/Vj6PlsA0wsP8mQumCG/dEtVDWOrZz+XABh4RxfUE05KndE9Exyf3pCRSoGWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243389;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZdZ8eHkfSbODGtURJ/dcLlUijkDKNc4ICwSEO1owcXM=;
	b=ouZebV6d8XdH8JgH6uTfqJyMqZG+lRHjJJ9bMQWjLXHc0XDmQAVvbrHuAsBNFKKFHz0i
	 q+05xSw0uADCbN/VfowoUyzLAmCr2Rec3Wd6XaRJflKMBWz47+0i8n2ciroVuSESIqkbQ
	 K3Ncm2kS0P/aLgfhHu5mPf63qZqd+idn6PFpUa3u/qZBC7Bht34TMh7QvJ1qDjOwzs7Md
	 Vb6+fqYLSuZzP8RKyQcBUwghSvph/qx2WDC17FsN7ibhCiGiGX5S3PgyV9XapPKnrRut6
	 qbBoEsudqvtLsFicEiI08ORItz/j85yP8xxLy/OsfwpuIBY33NDfxAaXLFIkohDifRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DvoZCOS8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4574606A32D;
	Mon, 14 Dec 2026 10:16:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DvoZCOS8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797243389;
	b=0JGhQRm/QfcbURdI6iNuxZrQ/tHeOCt5T+4IyJvHI0G3n6DxvWJpCvBUc3ayvzXS1fw1
	 K80C0ymhP7KB7gerFMypEGUIBlNTiKl3tbAaUj2ha7llTUx1xgtxmHqb9wVb8IIJp6DHK
	 YVs4eatKTnUT/H8pbwouqvq1K2ajBGzkqXYmRPxwbjMgZ/D98zUlwv+gkz4cw5KfH9qXS
	 OS8WrsxRDu746lqW+jdw7TmiYs0asC6DlUc+yx5KVIuL3beG7hZgDCCNKHOT4Ihq96O7K
	 ZCr5Ptemq3gH2mHBQaMNbfPg5RWqk9mXkEuZsQnv7aoGGsMErp2Ifj/DgkxDzTmwg0A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797243389;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZdZ8eHkfSbODGtURJ/dcLlUijkDKNc4ICwSEO1owcXM=;
	b=yWqqTnqfglO23Q/q3K8A41mexpVVpps9c0zW1SsWXLk7II+5VZNQc4ujs46Fx+KeBRZY
	 ROsRIhIoqJkXckGqm5vXNrtCLdke9D5tfUIRJXAelieStzOUTm9+cVRrRgpZ7fiya3uYa
	 u/19rTPrLseLN+ygCYTUWkx6dXRCo0/xZMN5YdrP5CbgBhBb+8eyktPSij3hCY5MZ3Xux
	 7rLXps+TqExpQCUhFT/5UBDoVzIdcnZ779sDiwGUYmdhp+Z2/hfpSwAtFAZ1LYxDnshSA
	 0XTpODhnZNBZSNTKvKY05jcKyUs4yr/gjzbHqTz0AqOMOWpEw5CedjxK69oNL7FyrqA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id ED1C21F0156F;
	Mon, 14 Dec 2026 10:16:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243389;
	bh=ZdZ8eHkfSbODGtURJ/dcLlUijkDKNc4ICwSEO1owcXM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DvoZCOS8CQH5kd5qEXXzRnKwpQbBRPc6vwauSVUdXZNKss1TdkoL3XHsFQi9dhwO6
	 Iut4FqO1WA4mmex9PHnQHXF6TlBm0LXVPcLJJJ/aoRuQQaUSG8BpmwKS2NjzmIa3bk
	 QYTfzJ5BesQqnqswVtuP9vu8xP/52heMm7bNMwct+xjMja4VbmEMCUz7/DeAYJmL90
	 J4YrYRUVucqi37r+BwJj7L8m4CwsoBUAAw1+ieIyA/Ca1vqQyy4QPK368HXWTJyU0I
	 QK4JquxgDgG6+hs1vfsIBJg8Rl90HXH8PgBpRNPVVbVtnAf2It1H3epXtYBh7NHxG7
	 r9TySJ6UO3o6A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7B5C153AFC;
	Mon, 14 Dec 2026 10:16:28 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Date: Mon, 14 Dec 2026 18:16:24 +0800
Subject: [PATCH v4 1/2] Revert "clk: qcom: dispcc-sm8550: do not park the
 MDP RCG at probe"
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
Message-Id: <20261214-b4-rcg-v4-v4-1-6cb064cb7c16@163.com>
References: <20261214-b4-rcg-v4-v4-0-6cb064cb7c16@163.com>
In-Reply-To: <20261214-b4-rcg-v4-v4-0-6cb064cb7c16@163.com>
To: sboyd@kernel.org, andersson@kernel.org
Cc: jbrunet+clk@baylibre.com, linux-clk@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, abelvesa@kernel.org, bmasney+clk@redhat.com, 
 Yong Zhang <zy349931@163.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797243386; l=1318;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=l1MRVpJK1ZMwE0eCyrqcCK7kOiF3zEhBOXU1DwdPt5o=;
 b=IrvDtqO8dHbcVXjgp/GUr+44nXAZZtalfSIXkcqkLDNPfuf2QcF+xl2Id3f6TkTO9bh4qKq0f
 v8B/RKpIrUFD/jt3G9FSLBRMFzIN+7NRYcHjq1qqfTep/u+sjOrBOwF
X-Developer-Key: i=zy349931@163.com; a=ed25519;
 pk=hK76ZUNMQCDoS1asHLzFDYD4z4nK3TOXKcb30dSPTVI=
X-Endpoint-Received: by B4 Relay for zy349931@163.com/20261214 with
 auth_id=1867
X-Original-From: Yong Zhang <zy349931@163.com>
Reply-To: zy349931@163.com
Content-Transfer-Encoding: 7bit

From: Yong Zhang <zy349931@163.com>

This reverts commit db2fdc637d820c3fcd161c1b899aecdf2d8cf218.

The no_init_park variant leaves disp_cc_mdss_mdp_clk_src running from
disp_cc_pll0 while the clock is not marked enabled.  If the display
driver probes after late_initcall_sync (for example with
CONFIG_DRM_MSM=m), clk_disable_unused_subtree() disables and resets
disp_cc_pll0; powering on mdss_gdsc later while the PLL is off can wedge
the GDSC and make display probe fail.

Park the RCG on the always-on safe source again so the parent can be
disabled safely.  The init-time timeout is handled separately.

Fixes: db2fdc637d82 ("clk: qcom: dispcc-sm8550: do not park the MDP RCG at probe")
Signed-off-by: Yong Zhang <zy349931@163.com>
---
 drivers/clk/qcom/dispcc-sm8550.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/qcom/dispcc-sm8550.c b/drivers/clk/qcom/dispcc-sm8550.c
index cae4643ad..030fc7ef1 100644
--- a/drivers/clk/qcom/dispcc-sm8550.c
+++ b/drivers/clk/qcom/dispcc-sm8550.c
@@ -622,7 +622,7 @@ static struct clk_rcg2 disp_cc_mdss_mdp_clk_src = {
 		.parent_data = disp_cc_parent_data_8,
 		.num_parents = ARRAY_SIZE(disp_cc_parent_data_8),
 		.flags = CLK_SET_RATE_PARENT,
-		.ops = &clk_rcg2_shared_no_init_park_ops,
+		.ops = &clk_rcg2_shared_ops,
 	},
 };
 

-- 
2.56.1


