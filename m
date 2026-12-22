Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797972674;
	b=aQyoCG74515J96KXlhN8sUYymWiD1Q76tTgHfd42IojlT7/idZp1caGFDf6emWiAu9pE
	 AaXVK+V1IAfNkNgNRVvOJpHi9YXbzYOYdORT5rCnEojR1mKFVx8k+flPi1/eOxmdSPoLD
	 w9cUjYMIofhd14nejwLns4sFTbYx5I3dq4xmHdoDIgGa6CDCEinw2h1iJ9RarOt3oFZX/
	 7DmWSuG121HAyTdrgrrjHIUMT/TdZnbQ5j5fUpaJop88WMxTL5+jx1ygZUZe4XKOFYGIh
	 zo7rF/HFrVOlrE5DbX9wOCJh1y8p1Xvc/Xv1RvfNu8kHk31nk2Bo05qx+X6DdO22+NQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972674;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=laUbRzr+OjraGomrJCMhCuohdV0zCaLwMiQoZoGaBXQ=;
	b=Pl4nyzXi5JcETydJ4IQc3X68Al9AHiB4t5hDOoTUYcck+4FQGpc89o0C/zvR7Z4/vQ6R
	 Bq7nKtJbl/qaL5YAi9z+iXSPq3Icz0Te2mvjtuY71V9tRLB9Eccsb6IKCTVdt6aI5vhQl
	 1N4mO4qsBflnCm97i6shXCeE5cWZK0GWEvISOonpR0Dg9u7jrTOJp7xiQKzzed/si1SL5
	 MW5prfhKFZiCQSXZRCR1UbaDAYbfvAHDPaz0CWsrnv1wTF6rgsmgGeMJkVjhvrbyYMmqF
	 yTHGI+VLdt7kpxE6kkmlmf9Ev84NtEKjK3mclM0BBO+e6wqMitX8o7DUb3voMmPjWow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PYDIZAR5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38906606A6B0;
	Tue, 22 Dec 2026 20:51:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PYDIZAR5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797972673;
	b=y3Uv4l681wngtFQEzIFUA9Zm83zzPVagI02EALUTKz1t6qDxTyXtXLuMWRGvkgyX+3ls
	 K0CC1ehEmGebKJsujHTqW5vgMYBnZP2V3KNEG1czM/+HHhdhsErCpnHhyQXBufsDAY7hv
	 1L+tdmUrMHn7WjsdIVa2rY4FV5BDOkG8l+3VarGEy/1dfH9tlq9opFNHhf8BfhjGPr63i
	 kYVJhEFCKuz0Th1zZHrJg5kexe67mJUn8vj3tZsHQjZVA6qQ/o5MT1gBKte0niVNNxtOP
	 3PVKQ1AF0evbECUOmA2coEIN/sz5YkoJOVwdJFw1Hr06GpdI4rh9LKyFJBEldxJ9Bxw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797972673;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=laUbRzr+OjraGomrJCMhCuohdV0zCaLwMiQoZoGaBXQ=;
	b=vAasfGPRUL9jYMtCURUX7C40BLvgtJCVbZQn/lTkFTFZkLQLSlRidFdC4cTN//1JAMFq
	 J4VvAHaJo6w3tmpwU824aYT+QPQe7BetT/ojUJvsViG4ItDuxe+nDSG1BodBWhwXf9x7D
	 l/t2tN620TTp/nU0pyp0kPFjrVnPtHxVB/dw7LwLb/ryKbnMKRTV5O600NoRrpdTqPMIR
	 XxSOncTv6tOPVLG8TTioqgdWvQg1OrLE6z10sGhWDnca1ramG7lAspXyMYFbPPKfIUMMg
	 9M8BfjjH7LR+/lkPBppgLo95yCk3pUon7LFJA7Wd9XZzlGLup8lkbRQa06q9lYHerCQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C214B1F008B4;
	Tue, 22 Dec 2026 20:51:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797972673;
	bh=laUbRzr+OjraGomrJCMhCuohdV0zCaLwMiQoZoGaBXQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PYDIZAR5jgABrRrGcX2T43i+FyxYyWRCnCdSbTW/zEPdqJwsRA7QXWqbiTRO8auGV
	 C/+Q/KAwen/fqiRgDrZPmUrUVy/xH0iGENAFB3iqEFyO4MJLCCS0E8t6UACXQNm110
	 BMhRw1vALbH1bhQmUfcGCRmBoyPiRqm1bYCTGGRod3YK4ANjRJ5qn4G5U90P2xF0Tt
	 AGQHXEUxij4fdNrGTQIFTSKUy6UyUWx38bpFzFqgZ6v+GtqtzU74IbE+0+Eijb0kGx
	 sQyK845xQC1GqC8BVG3YaaBiFLLQYT8YONSNb19edeItzYR8RfWRlcjpPe9GyEtUEc
	 xmrjGPaGe/2OA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4BF0F56AE5;
	Tue, 22 Dec 2026 20:51:12 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Tue, 22 Dec 2026 21:50:19 +0100
Subject: [PATCH RFT v4 07/13] clk: meson: pll: avoid infinite recursion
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
Message-Id: <20261222-aml_pll_clock-v4-7-ea35e7707803@aliel.fr>
References: <20261222-aml_pll_clock-v4-0-ea35e7707803@aliel.fr>
In-Reply-To: <20261222-aml_pll_clock-v4-0-ea35e7707803@aliel.fr>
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
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bWo21zA5XMFhc8XDNbh3PJXYapi/K/Rmx52xrqxLNHu
 /FERG5XRykLgxgXg6yYIkv/XMsT7y4fPfN1j3oKzBxWJpAhDFycAjARpVpGhquKtnkt5VHiK/Nu
 bLkrd+jYsrj8fXZKtSbhWzZ9ZT+59hzD/5pb2xRTz8msmBNV3fhZPzf+7rsl99/ub9P2cdaxj15
 RxQ4A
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


