Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797531859;
	b=1Fw6N0jZGs22w4zGINJYtLJRpMzOj2qnlCS47qWG2tKGL8ZiHtyVM/DRUsaC1defQsNM
	 DGHKkEPZnQ7NvWtv38chAUPw12AX3ZGUm5yD4dia4vB6bQ6or2ZN4YJk13hBiHUm+SL2X
	 OlU6PDfDSNApqic6fGAcAMbF6PkOfsSdI9EKHu/oOIX/cnJa1YTN9S/0qItXZ8xrYIqtX
	 8v9t68cQ14jmIqrEnnzm3bGRhxdAB734Xj+dAA8wftY5ZDP0Ss0bewiiWRaNbHBXeGX1p
	 uykxSDko+P3iTp6vT7lovyt8ActANs8FrO64TKNwIVUajiWqRfbAGGjauZIE7Zep0pA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531859;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=laUbRzr+OjraGomrJCMhCuohdV0zCaLwMiQoZoGaBXQ=;
	b=egVqadDlAak2ZBDR+Kamry2prRDn22Wv3p7Hg1Nf/6Ku8s8d4OSUN/qzv4Pj6tftOFIS
	 YCzlD6fHJLo4L4dVNdx14e08In3Dgy2PGTn76uTqa/DPZ+6Nbj8BiXpwphuldxKSPU3Iv
	 ksvdjw7t4BC36F+JbVVG0aufIBWbr2qntWo4K0bM0DDX6jK3FJjxTcyNc4bbg3RUdZy6a
	 l77tDrxLGfflm5wjCgqNyrnqw4g0tqUih7gb0Vmf/USvB3tDCNTegDhc8QDsEtb7QtA6J
	 MRlz4fHgxZrQ7XmFTk2ZBEUrRFkvrRolGunBdVHj/XMN4kja1YBRXmSVgFA0A4f8c5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQJGRRWs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A18E7606A692;
	Thu, 17 Dec 2026 18:24:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQJGRRWs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797531859;
	b=SMvE6wMVrkfImdRimkVZLc1Is6Y4u4K2xyjHP/yzjYtbpostOA88C9//cteEfWaN3h4d
	 tMDQscY+NH8QKA7yjYn7kyUuFtOF1uj9SI4BwMjPyfz3l0F3fJCc8/rdr2VvxTKX2nsWR
	 j+H1iDOLff73qZ6bvzFbQHGFVX7H83c1M7EcWNtHmajOdf+wzNgmL7VkTATo1AeXr9Hsj
	 tJ94IyrbUdHJiusRM4IT62V0QhuO0hScO8CdUbGMMJm3TI7XYpwcmXPZmgcKScebljyAj
	 kqEahrxuSSBSkSCvFXlDSo8Hs7uSo2oMeyRkD85FYlLcUslsJDb56/KIAG0UckpqdoA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797531859;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=laUbRzr+OjraGomrJCMhCuohdV0zCaLwMiQoZoGaBXQ=;
	b=EsASxzYyxBFAuP+vRRksoU1phyvoWJBzSMoQQTnhzawxsAYusR/4khbzV8vJJGfcKngx
	 nGUjQ5V2/kgAQHZCCJANPQ1bla00Oge+cLsBnNDlQUT3oAXCqxp9Djtz6Bi6Sp5T6m37h
	 uReJIWahbXQaXrm9rxavwcZkZh9xycRmuiOW0XMYOomeleAMVxl5w2xnaR/PBDxpYaHRG
	 iL6ykctm8A1qnMXzRMDqdE2eu9vHkP74yWtg5qu7itlulLfPDuCCfnq06cyzKTlQJJILf
	 gh/qZHz817fwBNVCgvPqvNV98ADoYdObFjyBBaJMibgiXBTKhqZPoXPl7+Y66lf4oWw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 016E71F000DB;
	Thu, 17 Dec 2026 18:24:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531859;
	bh=laUbRzr+OjraGomrJCMhCuohdV0zCaLwMiQoZoGaBXQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OQJGRRWsX0B6VhPMGu0m9qcp8hhlX2g3x8keew2v6YovQCkWmX5wLSssLvs+yugwj
	 ROinjNCfLHSiPnYq49W6uAOEMXJeJwM++q+kWZ9gBWDVm1ZJKMQ8WI3YDKZb6HJchl
	 IrGOPeYOuPmOeEDOAS1KqMaU8IjboBBbgAATKFJsnlNGHP1ILWvt0Oxflmgmp0fr7U
	 h6nneo51ht0kEP2Malzaf105Bf8c4D/LUEM3L7LN7YeSCrcK0pUAhRMQnhUTOXl9UV
	 tKD0Z1lYUIU/J19tOMKnGIpL3Ciw9VbnDLr7sovgmH3JZLzqBLEkzC2VyzBIchVGJx
	 Ty8WyOBqItnzg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6A64D411EA;
	Thu, 17 Dec 2026 18:24:17 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Thu, 17 Dec 2026 19:23:56 +0100
Subject: [PATCH RFT v3 07/11] clk: meson: pll: avoid infinite recursion
 when rolling back rate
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
Message-Id: <20261217-aml_pll_clock-v3-7-a4a73d5a8d9a@aliel.fr>
References: <20261217-aml_pll_clock-v3-0-a4a73d5a8d9a@aliel.fr>
In-Reply-To: <20261217-aml_pll_clock-v3-0-a4a73d5a8d9a@aliel.fr>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jian Hu <jian.hu@amlogic.com>
Cc: Lucas Tanure <tanure@linux.com>, linux-amlogic@lists.infradead.org, 
 linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Ronald Claveau <linux-kernel-dev@aliel.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2651;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=48vc7T8qJp/kjxMVIk+TGYP/TFC9Qa+ObsvREmGlil4=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7aKxsmWSCXJq4w315akhiW+5lZ2W3+2+jizWYjXFNPzA
 ZnBq2d0lLIwiHExyIopsvTPtTzx7vLRM1/3qKfAzGFlAhnCwMUpABOZqc3I0LK60ejycwYBk4A0
 9jkRH5KfiajIFKVOMo3/yMWmtbevn+G/m/OTPo7+yB33uTVY66NSzpRP0tyeo/pQOfKQeeSkKiE
 mAA==
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Reply-To: linux-kernel-dev@aliel.fr
Content-Transfer-Encoding: 7bit

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

When the PLL fails to lock after a rate change, meson_clk_pll_set_rate()
tries to restore the old rate by calling itself. If the PLL cannot lock
on the old rate either, this recurses indefinitely, as noted by the
existing FIXME.

Remove the part of the FIXME about infinite recursion

Fixes: 7a29a869434e ("clk: meson: Add support for Meson clock controller")
Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/clk/meson/clk-pll.c | 34 +++++++++++++++++++++++-----------
 1 file changed, 23 insertions(+), 11 deletions(-)

diff --git a/drivers/clk/meson/clk-pll.c b/drivers/clk/meson/clk-pll.c
index 72092e477c69..0f729ac1f9da 100644
--- a/drivers/clk/meson/clk-pll.c
+++ b/drivers/clk/meson/clk-pll.c
@@ -467,8 +467,9 @@ static void meson_clk_pll_disable(struct clk_hw *hw)
 		meson_parm_write(clk->map, &pll->current_en, 0);
 }
 
-static int meson_clk_pll_set_rate(struct clk_hw *hw, unsigned long rate,
-				  unsigned long parent_rate)
+static int __meson_clk_pll_set_rate(struct clk_hw *hw, unsigned long rate,
+				    unsigned long parent_rate,
+				    bool try_rollback)
 {
 	struct clk_regmap *clk = to_clk_regmap(hw);
 	struct meson_clk_pll_data *pll = meson_clk_pll_data(clk);
@@ -505,20 +506,31 @@ static int meson_clk_pll_set_rate(struct clk_hw *hw, unsigned long rate,
 
 	ret = meson_clk_pll_enable(hw);
 	if (ret) {
-		pr_warn("%s: pll %s didn't lock, trying to set old rate %lu\n",
-			__func__, clk_hw_get_name(hw), old_rate);
-		/*
-		 * FIXME: Do we really need/want this HACK ?
-		 * It looks unsafe. what happens if the clock gets into a
-		 * broken state and we can't lock back on the old_rate ? Looks
-		 * like an infinite recursion is possible
-		 */
-		meson_clk_pll_set_rate(hw, old_rate, parent_rate);
+		if (try_rollback)
+			pr_warn("%s: pll %s didn't lock with rate %lu\n",
+				__func__, clk_hw_get_name(hw), rate);
+		else
+			pr_err("%s: pll %s didn't lock with rate %lu\n",
+				__func__, clk_hw_get_name(hw), rate);
+
+		/* FIXME: Do we really need/want this HACK ? */
+		if (try_rollback && old_rate) {
+			pr_warn("%s: trying to restore old rate %lu\n",
+				__func__, old_rate);
+			__meson_clk_pll_set_rate(hw, old_rate, parent_rate,
+						 false);
+		}
 	}
 
 	return ret;
 }
 
+static int meson_clk_pll_set_rate(struct clk_hw *hw, unsigned long rate,
+				  unsigned long parent_rate)
+{
+	return __meson_clk_pll_set_rate(hw, rate, parent_rate, true);
+}
+
 /*
  * The Meson G12A PCIE PLL is fined tuned to deliver a very precise
  * 100MHz reference clock for the PCIe Analog PHY, and thus requires

-- 
2.56.1


