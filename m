Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797243390;
	b=ihLUkqGNlHuJBLo7n+NScEvHKqh9yFrdBJWIMA0lMbOCBLYmLJ6K4oDKnjsCfwXQb6tp
	 uSEbZtN5LZMlx0iuVyWUuwZOwBXVMKm4hx1FmhOZ3a8gVlc7mV4EL/Q0yryxRQRaFHu9I
	 u3RQDoTNYUw321XCY3OMMi7vhmweiY9lNg0pB/ob+mM7btICV9EyJXH5VxKaWe71tF9aU
	 IvWiiUActy0Af2FiMZGDuBIo+w7sLXIKzDeghnOqkTz6r8iAKekecvaqESQPgA8Ihe9eF
	 4JhE18JEBYfcxSmY3pQGYo6NdF77xjn1YJBA38tYQ3HIh9ijQ5ehyNbgCxczKd+g+iA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243390;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=n57oiTFeFKiWcGKvjM8NZUKx6h7g40pPed/1JkHRhr4=;
	b=M9SQiHksduCWZW3bLOfgfCWu2/HyosBBStVp4TDQz+OUdDuzi1AMQL/UoSKjP3wchWkW
	 xL0kq5PPPTVBio2RyouzszLfHUI8BSjmkb4fWIxOWM40J43QHuKAd6zjpONoMHTPnOnvZ
	 bz5OOt4VG/wN2TcROG5/8h4NfYfvQO40sh0QYJzF3vwCVVbWXnLa7sjps84cV5YvjjKRx
	 sc9aGXf52T/Al2QXsE1hBg6WLs6dTPHM8/0Db7JGSwm3uoRf+1v2PBoTg7pBCAuJtKuKQ
	 /6BAVCkj0e+SQdgC1lDZDrsrDxaQPF1eIc3rcyLrYvng3zlho0EyOGjzZ+42+or6iBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EBgk5ssr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48E9B606A336;
	Mon, 14 Dec 2026 10:16:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EBgk5ssr
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797243389;
	b=aA/Rl2z2u/46f1KkLHfYLyGA20a4I47cC1kycZMUD6DemyZmzV6XIcAjK0jAWrJLIGqW
	 pKDH1brD+ug+veKzTOynHz1x8YX/qmncCVlf/XbpUmuOZxWV8qaG/ygrnbj/lz6W5tIp7
	 REscXM9Gbx5S5r0pFooAcI8SPTRgXJjgIAHtuOe/Fykm1ChDtUGYuVtJy2WoFU33v+PaB
	 Rau10lO3Fej5RpFh99FDeTLlVJZW5sBzJsTECcqhmTH6DdTSoZt0HZByZMlWe0nkNaJgu
	 8cAmMFuNlumJsX+NOvGAkTeOT5qTMgqe64mi0nXft9yL24Oo+N9wazYhSceJnX6g/qw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797243389;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=n57oiTFeFKiWcGKvjM8NZUKx6h7g40pPed/1JkHRhr4=;
	b=t7CnH/jYs5g7KFpZslpnc8iQk8LZeEovVo3fS9Af6J4TwzvWqxkaQ25Jo0WeJ59LpbCb
	 xHd5G4LrJh8AqnLozbnFJn4fL8S42Ma5snmAse4hf7l299t4kaFdIbHNuZcUIingwLegl
	 DYRcj/cDJYYc6n8Zw+zLiExTkqYDeMMgmx+99oRwRCWC4/35qmCR0lWpvw+h14e5owbA8
	 gpsNsha2Hapv2t4o3xiOumUUvzJ4hjUL7a0pCF4ie0fA8pNwKHcXd9hm9a0UPJY6scBR6
	 anF36UCNNxnzuW3xy033Xc1WoRRnCWuGUbHn2j14/eep2y/kATFlapWfObK4N0EZetA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 27C3E1F01564;
	Mon, 14 Dec 2026 10:16:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243389;
	bh=n57oiTFeFKiWcGKvjM8NZUKx6h7g40pPed/1JkHRhr4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EBgk5ssrnzNXNmlAo4iscCJwAOqPRA3b5s90nYe3PmcNdMcUB7hqRyL1ZTjbGGjkP
	 HX63nGTbI/CVo1gwlk1Rn3BRpy7AsXOjk7468CgCO2zdFj8J6hCx2Btse/lguRx/BA
	 IedRfUCOZNhQ/5HSNq0luQesI41z/suXJqeOvrYFE66d6pnrhjtGBcz7ZVKe8SCEra
	 55Stpn1AyFVsYitiYAG14xq41UnWd3A8Oab2/Cwq/ag5tgzfikhclRyVD8B1VYK1Cv
	 QaB+6F5cL0Xt5WdrIknIHzFeElduu37AHqKmmgmnuR5TFAB3FA9WUHDZC/Z0bQpBKM
	 7AqdnuK3nFOVQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A94BD53B01;
	Mon, 14 Dec 2026 10:16:28 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Date: Mon, 14 Dec 2026 18:16:25 +0800
Subject: [PATCH v4 2/2] clk: qcom: clk-rcg2: quiet the init-time
 force-enable timeout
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
Message-Id: <20261214-b4-rcg-v4-v4-2-6cb064cb7c16@163.com>
References: <20261214-b4-rcg-v4-v4-0-6cb064cb7c16@163.com>
In-Reply-To: <20261214-b4-rcg-v4-v4-0-6cb064cb7c16@163.com>
To: sboyd@kernel.org, andersson@kernel.org
Cc: jbrunet+clk@baylibre.com, linux-clk@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, abelvesa@kernel.org, bmasney+clk@redhat.com, 
 Yong Zhang <zy349931@163.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797243386; l=3454;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=NphSG2+YlGXnyydb7tdMGq/Ssk1fZRbDuLZXNqlMt1I=;
 b=H54TczBZPU2QGYOGEOOG7X3OStFsn82LmY5Ulq1lTnaj3FwDVAcK7YHuFRaUz2stsGbQkMcH2
 +qk0ea18uENAUTAm82nS+yrsSgXCg0inxVuLkAGf2xkRn+bP/bJKWY4
X-Developer-Key: i=zy349931@163.com; a=ed25519;
 pk=hK76ZUNMQCDoS1asHLzFDYD4z4nK3TOXKcb30dSPTVI=
X-Endpoint-Received: by B4 Relay for zy349931@163.com/20261214 with
 auth_id=1867
X-Original-From: Yong Zhang <zy349931@163.com>
Reply-To: zy349931@163.com
Content-Transfer-Encoding: 7bit

From: Yong Zhang <zy349931@163.com>

clk_rcg2_shared_init() parks a shared RCG on the always-on safe source.
The force-enable is set before the RCG is switched away from its previous
parent, so if that parent is not running at registration, the force-enable
times out and logs "RCG did not turn on" even though parking succeeds.

Only the init path is expected to hit this; runtime enable/disable and
rate changes keep the error.  Pass a quiet flag to the force-enable
helper and log the init timeout at debug level.

Fixes: 01a0a6cc8cfd ("clk: qcom: Park shared RCGs upon registration")
Signed-off-by: Yong Zhang <zy349931@163.com>
---
 drivers/clk/qcom/clk-rcg2.c | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/drivers/clk/qcom/clk-rcg2.c b/drivers/clk/qcom/clk-rcg2.c
index 9e3d7e5c8..316729dff 100644
--- a/drivers/clk/qcom/clk-rcg2.c
+++ b/drivers/clk/qcom/clk-rcg2.c
@@ -1312,7 +1312,7 @@ const struct clk_ops clk_gfx3d_ops = {
 };
 EXPORT_SYMBOL_GPL(clk_gfx3d_ops);
 
-static int clk_rcg2_set_force_enable(struct clk_hw *hw)
+static int clk_rcg2_set_force_enable(struct clk_hw *hw, bool quiet)
 {
 	struct clk_rcg2 *rcg = to_clk_rcg2(hw);
 	const char *name = clk_hw_get_name(hw);
@@ -1334,7 +1334,10 @@ static int clk_rcg2_set_force_enable(struct clk_hw *hw)
 		udelay(1);
 	}
 
-	pr_err("%s: RCG did not turn on\n", name);
+	if (quiet)
+		pr_debug("%s: RCG did not turn on at init\n", name);
+	else
+		pr_err("%s: RCG did not turn on\n", name);
 	return -ETIMEDOUT;
 }
 
@@ -1352,7 +1355,7 @@ clk_rcg2_shared_force_enable_clear(struct clk_hw *hw, const struct freq_tbl *f)
 	struct clk_rcg2 *rcg = to_clk_rcg2(hw);
 	int ret;
 
-	ret = clk_rcg2_set_force_enable(hw);
+	ret = clk_rcg2_set_force_enable(hw, false);
 	if (ret)
 		return ret;
 
@@ -1427,7 +1430,7 @@ static int clk_rcg2_shared_enable(struct clk_hw *hw)
 	 * Set the update bit because required configuration has already
 	 * been written in clk_rcg2_shared_set_rate()
 	 */
-	ret = clk_rcg2_set_force_enable(hw);
+	ret = clk_rcg2_set_force_enable(hw, false);
 	if (ret)
 		return ret;
 
@@ -1443,7 +1446,7 @@ static int clk_rcg2_shared_enable(struct clk_hw *hw)
 	return clk_rcg2_clear_force_enable(hw);
 }
 
-static void clk_rcg2_shared_disable(struct clk_hw *hw)
+static void clk_rcg2_shared_disable_common(struct clk_hw *hw, bool quiet)
 {
 	struct clk_rcg2 *rcg = to_clk_rcg2(hw);
 
@@ -1461,7 +1464,7 @@ static void clk_rcg2_shared_disable(struct clk_hw *hw)
 	 * the safe source is always on while application processor subsystem
 	 * is online. Therefore, the RCG can safely switch its parent.
 	 */
-	clk_rcg2_set_force_enable(hw);
+	clk_rcg2_set_force_enable(hw, quiet);
 
 	regmap_write(rcg->clkr.regmap, rcg->cmd_rcgr + CFG_REG,
 		     rcg->safe_src_index << CFG_SRC_SEL_SHIFT);
@@ -1509,6 +1512,11 @@ clk_rcg2_shared_recalc_rate(struct clk_hw *hw, unsigned long parent_rate)
 	return clk_rcg2_recalc_rate(hw, parent_rate);
 }
 
+static void clk_rcg2_shared_disable(struct clk_hw *hw)
+{
+	clk_rcg2_shared_disable_common(hw, false);
+}
+
 static int clk_rcg2_shared_init(struct clk_hw *hw)
 {
 	/*
@@ -1535,7 +1543,7 @@ static int clk_rcg2_shared_init(struct clk_hw *hw)
 	 * can never get stuck on or off. This ensures the GDSC can't get
 	 * wedged.
 	 */
-	clk_rcg2_shared_disable(hw);
+	clk_rcg2_shared_disable_common(hw, true);
 
 	return 0;
 }

-- 
2.56.1


