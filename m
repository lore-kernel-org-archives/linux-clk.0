Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797242634;
	b=hwdXrjjBNJYmlPyRDm3Ae8FhmHUVanhGs8GSgUPMu31ORhqKG5FP2W9h9rzkDC6V4Zf/
	 f3shumERRfdQJqmy9iI3r4AkLdvZtjrsElFXtyz5zXxo3lKGSh3cfnSTT32UUf29QMCs3
	 eRBlcIesDRETYwbq2XBh9Lj35Ltsipv4bxltrSwNMr+nYEenT5pkKVa1ViXb7k3iQMaCN
	 WbV7HtoU/JleeSfdQiOOox0A8VHL82yMcVYckPz4ECZlPGPpj715HMVEcCrxXOm05ZDZW
	 rNJPoa1rcWMbZ03ll33vRmQ1bwVPBE81rS3RV6JUCOXbfXX92vaJ5lDFiq06s47I32Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242634;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZdZ8eHkfSbODGtURJ/dcLlUijkDKNc4ICwSEO1owcXM=;
	b=xETvQzwBpijjQNrsqaXok5ywY7/K3mhdqlf18StHWVZkbM8h9g/qaTsiBmr6iApNusXO
	 /5d5yugbjJrd5XxssQC/M1Z2AqBQvUHCkEOKWHaahN5NF1PHK+/tOe/9lFQ9kJK/MuTv3
	 ykfr3w5d/GcBFawDoOx/+RCAL0wiBIYdn2IOigvGXXZ3cRSbeZM/AWKfSvZZNdZWdJflA
	 ExMCxx//yZMeMK5Y0rGFVR582Pxwm9V2eP346Ypv7g+e5meoppGh4QWqYv/teQFAo1i8u
	 rpa54LjsmyPAeYxo3vTJ8CQ8viOCkcQxZ5xfnIFIm6MVVtoneoQgldnBa5Qbea+HnKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cPaLSc1F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80526606A334
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 10:03:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cPaLSc1F
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797242634;
	b=e8jerK5EZmwTIsNjU+0PthcZ2/HKQzXfJlMGVU6lJQ/5flb6NnldAlZ9TowOHMfVQ3Hq
	 BEZJdvbnH7DTFCri5RNPAukrMt0F3uNHx230DiniKsj0e0QY1EFmXND/wRwi4dafyOxa4
	 FvP2oPyeskIPctY1Mvw5DqWDWYh7Bm1M8ocl+mWEue6OWHBzFchFF1y1vYHPKAZQ4uX4f
	 zntbR1HdDA4sZZR/ZUSzTETrKS7f0EkBfsDobDPzrRKgnKtBoqu/JArzadUjcVpYWGNAO
	 VlwjHZIc+73jIgXJjJIdXgfAUu/DLs0TUGk9QVGlFj9g+ZLIyNUSS49lfofuZnd3VOQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797242634;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZdZ8eHkfSbODGtURJ/dcLlUijkDKNc4ICwSEO1owcXM=;
	b=l+7SUASUmmly/INB49E2FhKFMgC8ii8hNtMb2AZuvdlSwzjbfT1lfNZsJbK70zKdyFSa
	 vkRwL7qBGx7HfnzfxFxeAL+QPq+/YcGRAu+Sqq3srkY03Must3AxFc0rKjlGzBSsWuGr8
	 yn9uim7MqKDQIL2XbTrf+66EjZDp46vrcZdXz1pCnmW/WTOOCtve2XUUjfeLtAFDKQo6i
	 WufHdXhiFXr2vZP5v8nQzKWc85WuMntLaLqTsfwPa8cYDoO8fC3UDsUOZzDGsKRHiz7HW
	 /SIy3kqXCb+Z1YbE9fL4pmJ/kw7DNGjXr56IgmBloJHl6dOZwnM9xnCqUyWtieRAe+Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 753511F01565;
	Mon, 14 Dec 2026 10:03:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242634;
	bh=ZdZ8eHkfSbODGtURJ/dcLlUijkDKNc4ICwSEO1owcXM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cPaLSc1FYqdkgDfQiKLp7l0da1w0T2uMLSU2acipDo4mUgCB25us3zzSb/RuDPwCR
	 jzZzuEUAQEn4ZcMSxiqaubYbuWUZhLpxD1qeJh29etKkPCXblWLEbq6ON9TG7Spu2r
	 P6qOL4WQqrqXaprFCiQIXt30yvvQl7hsPouKr5Nyhw5vY7l4Fd+VqO+JAEqt1YR/Z3
	 buzVlAL6Kk8dDlJR9cIoDiH1v3uKKBISfMCxTLTl4FWWvscnROzlbijDCnjqEyOMMl
	 7hgzYAmvJ/Dl+8TQc+hlVIuSjirKpTnuLM6xVboBfhL7gtsfu6aWF6L0D0bF0DqcwJ
	 /dcDO2Kxas9PQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 02DA253AEB;
	Mon, 14 Dec 2026 10:03:53 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Date: Mon, 14 Dec 2026 18:03:50 +0800
Subject: [PATCH v3 1/2] Revert "clk: qcom: dispcc-sm8550: do not park the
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
Message-Id: <20261214-b4-rcg-v3-v3-1-0266a86b4df6@163.com>
References: <20261214-b4-rcg-v3-v3-0-0266a86b4df6@163.com>
In-Reply-To: <20261214-b4-rcg-v3-v3-0-0266a86b4df6@163.com>
To: sboyd@kernel.org, andersson@kernel.org
Cc: linux-clk@vger.kernel.org, Yong Zhang <zy349931@163.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797242631; l=1318;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=l1MRVpJK1ZMwE0eCyrqcCK7kOiF3zEhBOXU1DwdPt5o=;
 b=MZww1ImDaFSJbFnuyIBwmdJeSwTSH7YNVfFRwI2TSOlKqH+mMIuRwVYUCBxjKmgHFDKBIWVpd
 S+tIU4t8ZIiBaOCfLyfidb8e81TgO1YwqifrOi0OPN+VuJaDEtcYIy/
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


