Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797243389;
	b=vrYvUNI4BCyfvqL5e6jLOQZZ1d0+e1UlmjYBpx4zBAKkVQ7QAAve20Ssvv2cS1P1DAfl
	 eoFOWTquxqS78UcxwRYy62mby09HHnQ0I65vakVgfhSkD60M9Yl8YZKXxyGvmqjslZX1w
	 GsRayiGRzzJz/1JxLOD4xx7hRWubwcrNqCkC59liaBnH3UUQvwu2BZE9QLIrkKUlSoC70
	 Bp1Y8II8i6efyKHmNtnc7PcL1fh2BSk14fRg3ZscUHm+dcK2I6Puejsbu1eGHXbb6tmMe
	 ZEORf9AlJBKVqny7vKL6r0TPic247HIba4MKKFJwrvae/EKnc2ovvLwJsem+1UpJu6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243389;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=5EHqc4D11BBmaMHuV8ojWI+lQwqdPxE4LcoAXaA/M5Q=;
	b=eaPUEBtKBnCtv42qjX+s0/iBqwDnd5gIWhRnbUGpLwyCxWOwABXRCeSNr3RUlrErPsiE
	 6Umj3s2Y1QD94xq3f6L2n3PKLHnks4qd+XccHgSHe/eybTUadMducuHD0APFg1FyIXKbv
	 SUkLEYfRCNHJ2iERtNl35+ZcB9r6HyhmNDb837sMXNFNxCUktiuq3FKPjGmC8U+jrnG7i
	 W91dpTgPoIHKCsRh4jjslnzDu+g0o3ffFbp4aqp9j7qTO0JFhvS9ApfVXRpQD0bXrvo86
	 qD9Tpp4UytADnTVyHHsRnRsSRcAR9LdvCqJxhp0O3CE4WGStJjHdBBTKdb1J81Z5mjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="itm+u/6L";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 263E5606A339;
	Mon, 14 Dec 2026 10:16:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=itm+u/6L
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797243388;
	b=fd9/5wvtGsVh40o3sy2FKLwJpxFbEgj7aw2tuQHl2IarVfhkUGu1I0tkswgNEhW1iCeF
	 3+Vcfl0IKEDcqmGc+8KDZcXshBZ+kbUGKa3Ur8EKVg5c3o95PfXTnUpBp1AxQkKSpnlAE
	 bSEoZRvju/4fee+GkHee1V4uXOiq62XATp7vJ14/hECbA23Z89kIrH+FpbsVZGK6IScQo
	 VwBeg2W1oMNBgGsLepcvFtnup+bq2zMoYP1hh8mxk5CREYpwDe1X5Ulyx5CDKEqnjXULI
	 tfWhN9TokG5cb1nIIPhmJ4tPDyYOGuWjPpgaj/cXsQ2/9pPQrlNL3wqgyOsTuFOaUbw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797243388;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=5EHqc4D11BBmaMHuV8ojWI+lQwqdPxE4LcoAXaA/M5Q=;
	b=bmGvGabObY+NBsttIo379h+Y3be6MAm1hG/oiBhdqoCB2mx8XOhPMRJF/68PWTQluYul
	 lBMbRa7CteQZZWeMpXhEWbrh4WScHsGCB/yIpI+qEpqcezcDWrk2IKaKok4wyiWHMU6jS
	 zhDt053mtWtmzGBA3/tWLRrfnn33EaimTnQzGNMDc6FBWYNUtf8fC+v+X0Z3n7Ex+tbP1
	 xpUl5/5Ew39uID9sKso7AVnGrACu2DKPBTRqdMtY1Hi7wOkRH5rKnrJR0naFFEDrsXPx4
	 h+Jlz8ednOA7BccLdiXLwlVNiYxqft60AWltBBkOmpe9Eh4VI8PJSRkxE0vVD1BaubA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2B28E1F01563;
	Mon, 14 Dec 2026 10:16:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243388;
	bh=5EHqc4D11BBmaMHuV8ojWI+lQwqdPxE4LcoAXaA/M5Q=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=itm+u/6L88Xl0aFAN34sqabP7eKBXZoqivtbpZ6uKlhXKID53GU+Gv/1no4nkAvBZ
	 eBHKBMku32acCRdFKY+vSO+7hXf+mP9vbaNjYvtUh8TtLk6p/WinI8Bz9hWkU5gnpR
	 N900yU/LjKjuMWC2P+JB/zDfxk73HqDcIusYhT2EPjX7MmsbN4o5zPZ1Ramq1ZwTgD
	 jxNUkigiipTbFmnj301PhtwhLizcmUc1ZkeygkRAzeFI90gIL7TumgVA+nINd9Ropa
	 FRbGUr3Hl7fYF1S4TKCrhx8q3ijKa/JA5+6y/kLiBJMWiI2sSWRydGipdT+kXA4JCh
	 NJO2vPTHHxL5Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7DD4753AE7;
	Mon, 14 Dec 2026 10:16:27 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Subject: [PATCH v4 0/2] clk: qcom: dispcc-sm8550: fix the MDP RCG parking
 regression
Date: Mon, 14 Dec 2026 18:16:23 +0800
Message-Id: <20261214-b4-rcg-v4-v4-0-6cb064cb7c16@163.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MwQmAMAwF0FXCPxvQWCx2FfGgbdRcVFoQQdxd8
 A3wHhTNpgWBHmS9rNixI5CrCHGb9lXZEgJBaukaaRzPjnNc+XLsk3jf+q6WPqIinFkXu/9rGN/
 3A6GIzotbAAAA
X-Change-ID: 20261214-b4-rcg-v4-7d277376029c
To: sboyd@kernel.org, andersson@kernel.org
Cc: jbrunet+clk@baylibre.com, linux-clk@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, abelvesa@kernel.org, bmasney+clk@redhat.com, 
 Yong Zhang <zy349931@163.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797243386; l=1452;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=mBYRwf/88vzumX7/jn00LrNpwZZ6B0Xrbfriihay6R8=;
 b=nh5Ir1xuQsOBn0oTRd10qVv8mTIeSwbQIDjiOzdhT4Ofs/uOJtXGGqsLs4sRJPsFuBmy4Ne2X
 Dd/xnd9OC+0C9aZYfUyiLLJJnq1gxkOrqq/O6A69/ZiboZeK6aqk+yD
X-Developer-Key: i=zy349931@163.com; a=ed25519;
 pk=hK76ZUNMQCDoS1asHLzFDYD4z4nK3TOXKcb30dSPTVI=
X-Endpoint-Received: by B4 Relay for zy349931@163.com/20261214 with
 auth_id=1867
X-Original-From: Yong Zhang <zy349931@163.com>
Reply-To: zy349931@163.com

The applied dispcc-sm8550 change switched disp_cc_mdss_mdp_clk_src to
clk_rcg2_shared_no_init_park_ops to silence the init-time "RCG did not
turn on" message.  That leaves the RCG running from disp_cc_pll0 while
the clock is not marked enabled; if the display driver probes after
late_initcall_sync, clk_disable_unused_subtree() can disable and reset
the PLL, and powering on mdss_gdsc later wedges the GDSC.

Revert that change to restore the safe parking behavior, and quiet the
expected init-time force-enable timeout in clk-rcg2 so the boot log
stays clean without leaving the RCG unparked.

This series is based on the Qualcomm clock tree at db2fdc637d82, where
the no_init_park change is applied.

Changes in v4:
- Rebase onto db2fdc637d82 so the revert has the correct base.
- No code changes since v3.

v3 did not apply to mainline because it is a follow-up to a commit in
the Qualcomm clock tree; this version states the base explicitly.

---
Yong Zhang (2):
      Revert "clk: qcom: dispcc-sm8550: do not park the MDP RCG at probe"
      clk: qcom: clk-rcg2: quiet the init-time force-enable timeout

 drivers/clk/qcom/clk-rcg2.c      | 22 +++++++++++++++-------
 drivers/clk/qcom/dispcc-sm8550.c |  2 +-
 2 files changed, 16 insertions(+), 8 deletions(-)
---
base-commit: db2fdc637d820c3fcd161c1b899aecdf2d8cf218
change-id: 20261214-b4-rcg-v4-7d277376029c

Best regards,
-- 
Yong Zhang <zy349931@163.com>


