Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796590245;
	b=17BlQz+RWpRqvrAwPNFOdFJDJfRG/CRYwo88YcumW+K78F22hYncSbtsTQxAbl/MtJOG
	 KTwmbgj05yxf5/7ovi2M0xFUk4WusrTGZdP9H40sNL6w+76vl6T3nhLLA663Y532Q9kBD
	 okfWjDvJZddcXXPJ9Qv17iFHM6zPK9v5mZlzqo+8YQaH3P6FD7AL9bo9n8ihBl7dwxFv5
	 SJ8clgcmJP0Vq/QXmj3gp7DKQsoYJkg7McT3hCHGLTcUvRCc9OKHR2IzcZWPs4QXI+2l5
	 SvakCyq9Fr51kv5w/C9GBHRANTBOHQLsv//neMcAXWKU0fDCVD0SbVqkmkMv1IPPBPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590245;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8vZUGnfOWSikQhdOnFVk0t1S5M8utvdTb6pKGIiWkbg=;
	b=ZCHxra3oj4mY/tx2085Tm6IYX/Rc7usMaTJ5yQQl4t43RM0wqqwy4AynyAtIMNy5rI88
	 S9HJ9tVsbk67wYTc6YjNKT11k2BkZgmqzLvk8JfJAnQO3lWAZE4TZO11Qx8bsZp0GxXm0
	 YgpmnSk19oA7KK+4bA3Tva153b9zMunbE4w9jbyCnIsx64cmlD9S3gBH+Zpqcb3KEYWSh
	 aEzKcEbDYBiW1/fC/m+AWzlMcddD5bIX/dQfyIMLu9ByPp/n2nK68Vwd445XLJfUz+XsR
	 R/lL/RUcmfGneLsxgbNQ7SYoQuLTaMYP7t++8XP9VKhSHs86ry3cD0aCfGFkJbruF/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CHZ0MAX4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 932A9606A31F;
	Sun,  6 Dec 2026 20:50:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CHZ0MAX4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796590245;
	b=jsQOCLdIYtoFrmcSwLzjHgv2unU2Cea2LoWF/DYsP7aDucJguxODUMZrSh/oZhA+BWOF
	 aJEK+bESm8AKagOQXshzK5JJnhE2mx0GKE6XyDnkFKmFutvmDlTO42yeopjDFWNTymSN4
	 vXcI5rg4qM/Ic+TprgatBGVQumZI2/2mJ3tWVmA7zNoPICdkqDgZapy+suEJhjeAuLun2
	 /qC82MNzY3z1+Dm+XuI7k8XkShM3UjaOY9KVUTjRhjbDKMcYHLG54MWoQPgiEKOP4BHzL
	 RBDJNDxu0+JOxY6g7pKYuXayzgrwLKjBu+a4VmLmfyn2LnAq6ndBcrKmdRdNE4UIbeA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796590245;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8vZUGnfOWSikQhdOnFVk0t1S5M8utvdTb6pKGIiWkbg=;
	b=zI0RI77yGQDxrjHGe+dQrU9cHXKToDOF/PsmZ8NX2tTIxMShHqnXXR91DRiYlgNnBF2v
	 +R2btd6miqVcAtREP/YcNXwYlHImDR7Wf1wMFzbUtDtiXv3xs5ogcMe9o+caAxyUcfhAn
	 dYqtwQu7s6e+3otLwdENffRYLP5HtvTk+H5+g78+egqjsPIAGSmCnLt6Xky546lMtC24P
	 Y55OjygRzmmk2zn/TD3ek1bjs78mLfASzNEUEPSp+c/ua5eTO2WgAn29ei4rFTLSmxq4F
	 ppfEIZSdGjZai41gIIv9TlmRFtRgQG1CbGB68j2ml7IMbJb4WQptd4LW8YW0vs8ApmQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DE87F1F0093B;
	Sun,  6 Dec 2026 20:50:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796590245;
	bh=8vZUGnfOWSikQhdOnFVk0t1S5M8utvdTb6pKGIiWkbg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=CHZ0MAX4Y5fU6QL1TVr8wEzgG/po13ooyYjN8He1PxB1nxWGDRXcpOaIGenU01I1i
	 fSiwmCRi13kLqz3nZlH08MVH9vTDiEQBhO1J+NWllXbOX20iqpGIJwes9MHGDvL+cU
	 FYr21rHLKvUEPxcarM1GmHWx6fCIEvheDnz61QPuCBM9dNVzdQVdfvNuwgY3fUTIU2
	 G9teRuB/tGYoym/Pcrkv+RwKF3x41OFuBEuGWTEGCwZK5oU1pGl73mf6pXDaMHjB17
	 so9b89Ky/XumfEQ3qkkwBNyb+/glIJpgj+/v1LSvAwzt7VWVjUH2nv7KFzKQcbWdlV
	 gLknlbzrMb+wA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3AA175094D;
	Sun,  6 Dec 2026 20:50:44 +0000 (UTC)
From: Jens Glathe via B4 Relay <devnull+jens.glathe.oldschoolsolutions.biz@kernel.org>
Date: Sun, 06 Dec 2026 21:50:42 +0100
Subject: [PATCH] clk: qcom: gcc-sc8280xp: Allow PCIe GDSCs to power off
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
Message-Id: <20261206-sc8280xp_gdsc_allow_poff-v1-1-4ffa9a8a9e7d@oldschoolsolutions.biz>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/02OUWrDMBBEr2L2uwJrhdeyr1KCkXZXqcCJXCtNA
 yF3r6ih9PMNzMx7QtU9a4W5e8Ku91xzuTawbx3wR7ie1WRpDNgjWezJVPbo+8e2nKXyEta1fC9
 bSckQOUmRBufIQatvu6b8+J1+Px286+dXe7gdIcRQ1XC5XPJt7nCKGtEy2iBhxH6kCSMKTYkHL
 yx2kBBJJ/hv1mqH1/DnZTKzEcdlFRPDODr2TtGH+W7h9Hr9AHokPB/xAAAA
X-Change-ID: 20261206-sc8280xp_gdsc_allow_poff-663dfb653363
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 Xilin Wu <sophon@radxa.com>, Johan Hovold <johan@kernel.org>, 
 Jens Glathe <jens.glathe@oldschoolsolutions.biz>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796590243; l=2449;
 i=jens.glathe@oldschoolsolutions.biz; s=20240919;
 h=from:subject:message-id;
 bh=pdPDbBRRnM1nwiB76bmkvSt4+GxJwg4OHKusD5jcUJw=;
 b=3V0IDID0R9UZ5iojQ2kw2Y8B7qHdeQeHJ1gPEArZbTs+s5zhXEJDw/2TLeeuQGWio43gw91wV
 O8hcNhz4vu0AlO/UWKyKYO6PiLR3KIpSzqwdqu1dQbb8tYm2VMKC0nD
X-Developer-Key: i=jens.glathe@oldschoolsolutions.biz; a=ed25519;
 pk=JcRJqJc/y8LsxOlPakALD3juGfOKmFBWtO+GfELMJVg=
X-Endpoint-Received: by B4 Relay for
 jens.glathe@oldschoolsolutions.biz/20240919 with auth_id=216
X-Original-From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
Reply-To: jens.glathe@oldschoolsolutions.biz
Content-Transfer-Encoding: 7bit

From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>

The SC8280XP PCIe GDSCs were programmed as PWRSTS_RET_ON so they would
stay powered when the controller had no system-suspend support.
gdsc_disable() is a no-op for that state, so the domains remain on
across s2idle even after qcom_pcie_suspend_noirq() has torn the host
down.

The Qualcomm PCIe driver now shuts the host down in suspend_noirq and
reinitializes it on resume, as on X1E80100, whose PCIe GDSCs already
use PWRSTS_OFF_ON.  Switch the five SC8280XP PCIe GDSCs to
PWRSTS_OFF_ON so they can power off once the host has entered D3cold.

Tested on the Lenovo ThinkPad X13s: the PCIe GDSCs powered off during
s2idle (pm_genpd usage incremented, resume was clean).

Assisted-by: Grok Bot
Signed-off-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
---
 drivers/clk/qcom/gcc-sc8280xp.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/clk/qcom/gcc-sc8280xp.c b/drivers/clk/qcom/gcc-sc8280xp.c
index 2191e27626efb..b109f5b90627b 100644
--- a/drivers/clk/qcom/gcc-sc8280xp.c
+++ b/drivers/clk/qcom/gcc-sc8280xp.c
@@ -6781,7 +6781,7 @@ static struct gdsc pcie_2a_gdsc = {
 	.pd = {
 		.name = "pcie_2a_gdsc",
 	},
-	.pwrsts = PWRSTS_RET_ON,
+	.pwrsts = PWRSTS_OFF_ON,
 	.flags = VOTABLE | RETAIN_FF_ENABLE,
 };
 
@@ -6792,7 +6792,7 @@ static struct gdsc pcie_2b_gdsc = {
 	.pd = {
 		.name = "pcie_2b_gdsc",
 	},
-	.pwrsts = PWRSTS_RET_ON,
+	.pwrsts = PWRSTS_OFF_ON,
 	.flags = VOTABLE | RETAIN_FF_ENABLE,
 };
 
@@ -6803,7 +6803,7 @@ static struct gdsc pcie_3a_gdsc = {
 	.pd = {
 		.name = "pcie_3a_gdsc",
 	},
-	.pwrsts = PWRSTS_RET_ON,
+	.pwrsts = PWRSTS_OFF_ON,
 	.flags = VOTABLE | RETAIN_FF_ENABLE,
 };
 
@@ -6814,7 +6814,7 @@ static struct gdsc pcie_3b_gdsc = {
 	.pd = {
 		.name = "pcie_3b_gdsc",
 	},
-	.pwrsts = PWRSTS_RET_ON,
+	.pwrsts = PWRSTS_OFF_ON,
 	.flags = VOTABLE | RETAIN_FF_ENABLE,
 };
 
@@ -6825,7 +6825,7 @@ static struct gdsc pcie_4_gdsc = {
 	.pd = {
 		.name = "pcie_4_gdsc",
 	},
-	.pwrsts = PWRSTS_RET_ON,
+	.pwrsts = PWRSTS_OFF_ON,
 	.flags = VOTABLE | RETAIN_FF_ENABLE,
 };
 

---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261206-sc8280xp_gdsc_allow_poff-663dfb653363
prerequisite-change-id: 20261205-sc8280xp-icc-d3cold-ba773c83e28a:v1
prerequisite-patch-id: 0319c172dd128f75f12364aa1ad6b2f978313651

Best regards,
-- 
Jens Glathe <jens.glathe@oldschoolsolutions.biz>


