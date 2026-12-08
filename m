Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796751736;
	b=xGJ0RgYK/cqeQIXPnZIQeeOOJ5Zj23GIS92Iz5tXh0Whld7Qmf8iEeOnHEePTVMOKNHU
	 AqIogJAu9CszJDivbtJHxDOOGsdhEqb2F6D1sLCY3IsQ4FMX9ZEf4T6BZXwPvsShDmnig
	 +xb6n7UoE3MNkH8wrTSKKS/pGtthQuXhKYqO5cdbUNPZtMdIeA891bxK4aBkH65pWyhEi
	 88wdmmLlKCWpemFVVgWH9TsSvKx0JtmOUTTUcXAwtyPOH/go8kgoGhJmLl9XbHitlZX0e
	 BZmn81GWj4iPelrdKln+7RRgPYz904o0qoqvQCCTmsHxyF4zL6l/CSfWfL1e5MQu78Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751736;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+DJe9FWedjsYQMKIsiJx/XRKim3li3SnEgVm/5R3BYI=;
	b=pn0cGXRj26xeTQvAfD9ZsBrPzfQM0iPmmesvUPrhdShvRPwIhVFQQGxEdzraw5pT+MlK
	 BhfeOuRUrAN2Z/kK8+RBSKzDa+qF4MjrQr27QLjtVobx+ZMY8jJMHT51aOsZI3psgO7LN
	 fnHrtmGGMB148uL7wSBWjQlcN7apKHfRQSSPLhRyG1oCA4Ww14s0iinmMfig9XpVS4ttP
	 Mr2zkoN0VBi3lEN2s3TPCQuTkGRWW7Io0uvvsQM8EivHisZcdVPopkvZrSgdieNI0x/E5
	 GzoD+FUyUjqzr8b+pbkEL9D4iml0B3evYVIFuSJHQjGENojTkyPHQdoQe1iwzYOhN2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fTbN9QjV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2402606A31D;
	Tue,  8 Dec 2026 17:42:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fTbN9QjV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796751736;
	b=pglp3y4canpRoQOpjK+n9bPpBkg+CwwAJVU+7uAOJ4jtWzh1pjPRQHh+bVRRwibJjxzX
	 FnfncCifr6/6xyRpCJudN1aUWs0fN/ggU9UOErGVQ0375zP8YQddgLhkYjIUUHk7Vbpbn
	 UNTDtilzZEUJSOnbBiFX4QnpIkVGlrYh3HVHcUzL6jHavg+rFDBIfiBFj1c7V16BqSC28
	 lb6CKi/Li8fyFn+XI4ZCA+QsOPwlmIOa3TdVipttkGcoZ+1Z0ixzkLzcg+C8kuFWnZjuL
	 8CHVeOMelIVh9KgrGgwXLLsNugCVoq3Y5TvVarzM+8utouXz3dwrD+cJWt3Zz0p9qdQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796751736;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+DJe9FWedjsYQMKIsiJx/XRKim3li3SnEgVm/5R3BYI=;
	b=ndxtfDTNf9KSVmZf4dA6m6VwJnX2rJBwFCYzaMGjJS+B6hdnJL+DIg/56+CeOVCcuJ1D
	 HtNT1qZMJJkHgpKWIwtzifoJY+R94Rrcq0FquJrOXiLy4YuFlInddF70ir1Nnl8S9l6bO
	 eZE6FLkJAcYBgTqt8wiVQNQocur3QWgbMXWON3KroKtWe8tbQO/UkGSq+AofGCBO/xC6L
	 z9VPTYzskd+DY6gt5wfHEc6KMLGH7M05ilQPrCQahLP6e0cntaqGnzAO5zDaDHYZ9t+UJ
	 mkanTPV/SDIaUX2NrT048qCNOrmwWsqqNvPJDsb6eQWtzLmwhyo0fATUIcmf9O4F6ew==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B7B861F0092B;
	Tue,  8 Dec 2026 17:42:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796751736;
	bh=+DJe9FWedjsYQMKIsiJx/XRKim3li3SnEgVm/5R3BYI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=fTbN9QjV0K+BzQGFnR71lNqhVXAvDgmMUlzF269CT1sjCGNMCGf0bJnGRAKp1fx09
	 ShWFmWqhjicIKNP33OLdyA409s01g8Fxjen5F6Zsag3otAriDlA3gA3ZanAsATpU1x
	 8MzAyMxZbpzyibzVIlEQQLcp2dIFnKITJ/KFEcghhyeytM4Dp3jjt/HvaN1wIVBQqv
	 DuXL8ci9c/DsrSU9ENuFCLNQaVqLMGmBc5fRgQGs857RcNsfyZXnA2bQnS+I3zQFpf
	 bWVFiMqyka+itU4A+NUG9RwJcNLBpIy+ZrKaHSb3rCFppwjvdKY7h5GQBT3g2PNpi5
	 jeE22eszd6PEQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3B4F551456;
	Tue,  8 Dec 2026 17:42:15 +0000 (UTC)
From: Zhongyuan Zhang via B4 Relay <devnull+zhongyuan026.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 18:41:53 +0100
Subject: [PATCH] clk: qcom: gcc-sm8550: Do not turn off USB GDSCs during
 gdsc_disable()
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
Message-Id: <20261208-upstream-sm8550-usb-gdsc-v1-1-2c458c26e366@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQ7CIBBFr9LM2okUxaBXMS4GOraYgA0DpknTu
 0t1+X7+eysI58ACt26FzJ8g4Z0a9IcO/ERpZAxDY9BKX3qtLNZZSmaKKNEao7CKw3EQj44Nnfm
 kydkrNH3O/AzLL31//Fmqe7Eve29/OBJGlyn5aZ8SL+UYSQpn2LYvscz2WZoAAAA=
X-Change-ID: 20261208-upstream-sm8550-usb-gdsc-be5a4e32ab89
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>, 
 Zhongyuan Zhang <zhongyuan026@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796751734; l=3121;
 i=zhongyuan026@gmail.com; s=20261204; h=from:subject:message-id;
 bh=a6ERyL2HTIjaCBP/k71/UDYIJJUF4dsjcBKxpihXdbk=;
 b=wrWZ0kcltdaDoMKZn74nMwmj4w9OQI/z4GiMLbfEBk05AiRe0tSUlM+2XPARXm1kFmIAKnmTI
 UAmfmGOSCRNCk6kMSP9MShCaXjoBFdDI8bhMeS2zQxm0/kmRjczzmVO
X-Developer-Key: i=zhongyuan026@gmail.com; a=ed25519;
 pk=LXUzJruFhHk72kGUipnMzWjZmowP81WocjfgTfEt5CU=
X-Endpoint-Received: by B4 Relay for zhongyuan026@gmail.com/20261204 with
 auth_id=1741
X-Original-From: Zhongyuan Zhang <zhongyuan026@gmail.com>
Reply-To: zhongyuan026@gmail.com
Content-Transfer-Encoding: 7bit

From: Zhongyuan Zhang <zhongyuan026@gmail.com>

With PWRSTS_OFF_ON, the USB controller and USB3 PHY power domains are
switched off during system suspend when USB wakeup is not enabled. The
controller comes back with its flops retained (RETAIN_FF_ENABLE) but its
memories cleared: on resume in host mode it issues a DMA write to an
unmapped address (arm-smmu context fault on the USB controller's stream
ID), xHCI reports a Host System Error, and every device behind the root
port is lost until the cable is plugged in again.

Keep both domains in retention, as commit 8b75c2973997 ("clk: qcom:
gcc-sm8650: Do not turn off USB GDSCs during gdsc_disable()") did for
SM8650 and as SC8280XP and X1E80100 already do.

Tested on the Xiaomi 13 Ultra (SM8550; v7.4-rc5 with out-of-tree board
support, gcc-sm8550.c is unchanged in linux-next) with a USB hub behind
a USB-C DisplayPort monitor: without this change the hub and its devices
are gone after a 15 s s2idle suspend; with it they stay enumerated.

Fixes: 955f2ea3b9e9 ("clk: qcom: Add GCC driver for SM8550")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>
---
Same change as the SM8650 one referenced in the commit message. Neil
suggested switching SM8550 as well in the SM8450 thread:
https://lore.kernel.org/r/c3c3826b-ed90-42b1-998c-7b482b0cb051@linaro.org

Bjorn asked in that thread for a documented reason why retention is
needed:
https://lore.kernel.org/r/ufhknluapvb24r7p6sykxmj34gtjp6s4mejitj7d67uf6hobdq@4braukg5loxr
What I see on SM8550 is the host mode case discussed there: USB wakeup
is not enabled, so the domain collapses at system suspend while devices
are attached. On resume the controller DMA-writes to an unmapped address
(SMMU context fault on its stream ID), xHCI reports a Host System Error
and every device is lost. With retention they stay enumerated. I have
not measured the power cost of retention against off. Limiting retention
to host mode from dwc3-qcom, as suggested there, would also cover this
case; until then this matches SM8650, SC8280XP and X1E80100.

Only tested on SM8550 (Xiaomi 13 Ultra); SM8450 also still uses
PWRSTS_OFF_ON for these domains but I have no hardware to test it.
---
 drivers/clk/qcom/gcc-sm8550.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/qcom/gcc-sm8550.c b/drivers/clk/qcom/gcc-sm8550.c
index 80a44ff7d211..ec903f1d13a9 100644
--- a/drivers/clk/qcom/gcc-sm8550.c
+++ b/drivers/clk/qcom/gcc-sm8550.c
@@ -3063,7 +3063,7 @@ static struct gdsc usb30_prim_gdsc = {
 	.pd = {
 		.name = "usb30_prim_gdsc",
 	},
-	.pwrsts = PWRSTS_OFF_ON,
+	.pwrsts = PWRSTS_RET_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
 };
 
@@ -3072,7 +3072,7 @@ static struct gdsc usb3_phy_gdsc = {
 	.pd = {
 		.name = "usb3_phy_gdsc",
 	},
-	.pwrsts = PWRSTS_OFF_ON,
+	.pwrsts = PWRSTS_RET_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
 };
 

---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
change-id: 20261208-upstream-sm8550-usb-gdsc-be5a4e32ab89

Best regards,
--  
Zhongyuan Zhang <zhongyuan026@gmail.com>


