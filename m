Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797874792;
	b=y9j8bGNScX5xC+xS60HonwINTakAS5KXqrf9w/Hznvl5mKs7erBTu/jniO5Tw6RGkReT
	 fn3EKSH4332XdK/VqfsyYcsJgc4O0Vk0HVobqwX+F4CXwR7xfx++DiALEH1hM35rX+rfN
	 Ac/lx2NlAAFUkcnaDVKQ3D5vQ/++jUVxktKt7vRKt5MFLmxKv5t7OySPIjd0Mi4GZw5BC
	 Zo5u7jXpyB7aj773IoPtCU0zAMRilH4OxlaHYqcF+v+IEvzLLEemUEmfyppUFoLZwXCUs
	 6t4tUigDjZCsY938qCXNjNnvnCYLNJeBokhQkI79a8qa8dEri8lDvmsdLeXmOgu6GGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874792;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=aKpRFPZa2AF76tCimmENM2Mr2OlaE2EkN0G46n3Zwvg=;
	b=naj8NXDzFBh5z/WQuhpvz/QejECt4nXG4x1xFuHqmttu4+vvdnybiU9x5TCAMWn3pRgi
	 Iz9/Uczp77Tuah2mMVtPZZ9JLGg9T3JBf9+ujnHNF95Pr4WDXTsDgxGD/uSTtHB5Qw4q6
	 UNGy5+PvEwITKeepH0MUCi7DsKVTmv4JUFivSKXvl8/ECbRZ0lmac1UMibBmGe4pIRtU/
	 27OgPXTo3vi86aErr2Pe6LGkAXuRAR/Gw+YozUqrWSNC+qjZrK3/FyMkLRR5KzSVEHwrt
	 L6wT41uDhXUMmy6RZKpeRbaEqAmW7b/x9CZRaWTTwOj+mK6USb5UTiXIEKW0uf7BlXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IR83WhnU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D12C060BAC2E;
	Mon, 21 Dec 2026 17:39:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IR83WhnU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797874792;
	b=HolFz03iINHr7BFTOwyHVpNnT5d6k8XEw0rwcZor91tSn0MlFxQH+MAdoATg6X6SdV81
	 m1S/81cC+PDFFEu+NwVMcK9AKURGGiW5LMcARliUff+XJYNaVHXC06d3u7jeEkPLR1TWu
	 CqeBxzHkxVbpCBtQHS5+PIvR+3JsgUQqa/8l8cjLNXzi2P4mpqbgC0Uyl809XR3pESjpE
	 mLHbXTUMCsZRnyRpmL4NLo83mJWGW3ca0E0IkCsXXSeADWmS+ybLYtY975e0tw0cAlAfa
	 SBHR7dcSOrTUwXYCV+1D+7FLzfPehochfP6wpT+vhJP96OL/u2yTmL+jw/I2f1uHGOg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797874792;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=aKpRFPZa2AF76tCimmENM2Mr2OlaE2EkN0G46n3Zwvg=;
	b=NHs4UQqt5ddZwa3IdONtzuO/iMYnDRv6Xd+Rpsu85rAfQ6jWFf/CkMNuqJlPXNKisNvC
	 4x9uAouv3F+/blHy0HJWnS5P5cVpgyjHzkziJg/xDthPFSuaFUIFkyLqJbhTOph5KFJ94
	 Lo4JY+uFRE7HOFxv3lQkYzMY2A0e3SQr32qB5Os7vX1aK0yTUUx2uAMOAql/BH30hNGne
	 9JJpT2w3azNNplTRfXOIEagnX6BeBAN5k/TPKWe2hhj9Uvgk9RDynx7BH+frY6t8/j5X8
	 MBwpWDn6p/8XCWEttNdst3o6pLAhsqq5jaB2sOeZfeOQbMFkW2hJCApMRYVYzrY68XA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 945FD1F008B3;
	Mon, 21 Dec 2026 17:39:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874792;
	bh=aKpRFPZa2AF76tCimmENM2Mr2OlaE2EkN0G46n3Zwvg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IR83WhnUVPH44GMTpPCpYiYVn8q6ncQvnoLYu+4UESIzyJgwZWKBNfWsaKgOFeKCb
	 zwrJ+Y19XEv0eZn5/fIwLdHh8642iHV715s47x2euRqgWcg9LcQPLLBLE13ftM63DF
	 Jc8Aa5kL07CbxbVzGJWX8fmQxWn6DULWXbHDwfin2r2R84G7QTkH9arhut0X2+Lj8Y
	 Dpdbv0RN/XRiWM9p/wf5bRCG79sE5hz2xtz/C1818ZzmPedhMwsLDLjG4U/nvAaY16
	 gGJZIjRl+hyyvdzypKqBMaYTSqQai285bv3EeTJRqzhvIEVqqXjzcY55HCMosQcg5i
	 4qPqqRex8waww==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 23E66563CD;
	Mon, 21 Dec 2026 17:39:51 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 18:39:39 +0100
Subject: [PATCH 2/2] clk: qcom: gcc-msm8917: fix stuck venus0_core0 clock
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261221-b4-gcc-msm8917-venus-clks-v1-2-3ce1fb96cab8@proton.me>
References: <20261221-b4-gcc-msm8917-venus-clks-v1-0-3ce1fb96cab8@proton.me>
In-Reply-To: <20261221-b4-gcc-msm8917-venus-clks-v1-0-3ce1fb96cab8@proton.me>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: =?utf-8?q?Barnab=C3=A1s_Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>, 
 linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797874787; l=1003;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=JQfp5uzyx3d85aj1PjO9pqYo0NQS0RYyMTo3JPy0l1o=;
 b=zGllVe2YnVf+G0XmkOn29nfuKaLYsXemL91QYKwX+sgtYSyvW7pokcpaoyduBeuTYapc9T7hF
 QgqSPVYfm+NA/isVhdsD1aM//yyxXQ3Intya6EY1atbW8AtaOiD3qCH
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me

From: Barnabás Czémán <barnabas.czeman@mainlining.org>

This clock can't be enable with VENUS_CORE0 GDSC turned off. But that
GDSC is under HW control so it can be turned off at any moment.
Instead of checking the dependent clock we can just vote for it to
enable later when GDSC gets turned on.

Signed-off-by: Barnabás Czémán <barnabas.czeman@mainlining.org>
Tested-by: Devon Openheim <devopenm@proton.me>
Signed-off-by: Devon Openheim <devopenm@proton.me>
---
 drivers/clk/qcom/gcc-msm8917.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/qcom/gcc-msm8917.c b/drivers/clk/qcom/gcc-msm8917.c
index df84ddf21..6e0474848 100644
--- a/drivers/clk/qcom/gcc-msm8917.c
+++ b/drivers/clk/qcom/gcc-msm8917.c
@@ -3288,7 +3288,7 @@ static struct clk_branch gcc_venus0_axi_clk = {
 
 static struct clk_branch gcc_venus0_core0_vcodec0_clk = {
 	.halt_reg = 0x4c02c,
-	.halt_check = BRANCH_HALT,
+	.halt_check = BRANCH_HALT_SKIP,
 	.clkr = {
 		.enable_reg = 0x4c02c,
 		.enable_mask = BIT(0),

-- 
2.56.1


