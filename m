Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797972829;
	b=wEkV+h3msst2xGgURCSL8K+CoUIWQc3LqMgMYaXLEybrfh5oCHiuYLjmWAvvfNc15BNR
	 W3FjxObxGQWrVOcl9w/xMArWMA4xtGdor+ro677o9+clKVnWWaYwnkWbM0KDFbi2YDr8K
	 a1iA85BT/h9jLioQoiygctYpDGOpJmKfAoi080Xqb1aLuWlFcG3YziFzjdPv5o09zvwoG
	 FkCPVTwFwzwy7FpmjC4O788j3cO3KxuyOlnWBcuJNf+HBazuVY9K/OL+nMI3TwkNmU1DG
	 fEdZaNzPvxU33mYkUl1mzX3YruTbuQpynLAGxVDwTc9yPdUErFR6UcDjT/oCajwsrxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972829;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=466Q4PqCn2YaUfXkjLqUPGoBFrgyFPj+93c6SnrTRXk=;
	b=JhaI072lTrc4FQGYjibmkPoPvuiRxUwcNarxUNBWlY28v2XJeC7agstP1iVYvD8q9od7
	 KClonPwLRp8uybCvfL1wb2fxxirGyzg3g3Ude8hfZ4i1n0y478+5RHCc97cKyXLG1ButM
	 HA5UXG5fSTXqN7JHq4zkDbMfUkCS72NAge1mMFfDmvfH3LilMqNnz52e3EqfsylWjC4rS
	 QfCHpX1AMfkEr00P53OIxB4bcfvrTD/i3quGWe7rFrridzp0zdtMqzVP/KqeWeUj41ecQ
	 QOOQS7HxdFttjc0+r58/KMyzCl1/C3UeP4XWi9wTxir6zIc+3QN8gX4ugDzltgzuXLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WkQEUakF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E127606A333;
	Tue, 22 Dec 2026 20:53:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WkQEUakF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797972829;
	b=g7cb13lQZwbuxmpl2FMzWbPEa97+obRATFhxfE+8JU6HSbD4NAHpEQqSxfrW+9ZXsbn5
	 xPjM7wNh1AVpeLbltgN+oQyXZxSS3Dvef7Mac5nn3coFHvAVpVTZuQ8vlItIeu5y+mBCV
	 7Pwjt0KjtSyuTtoeC6CFZquoSacGUjO4i0I9LyQ4yn+tgDMqOZUoccxRVGF5ZgZEeYOk/
	 rlm0jdwkC+Go3O+7Cndv64zqkZqmOcs/r0SuqkEiDoIvdSFwNuAQ1oX0WNWYtOB/8oDXg
	 10HpYTQF9lEOfkWlqlEFw/yslEiRghPjJFYuk5C/0yMU7yLxcShWUKTCkIrSFRWZerQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797972829;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=466Q4PqCn2YaUfXkjLqUPGoBFrgyFPj+93c6SnrTRXk=;
	b=QTcTMi38Rt5cpdqljOktFC4Dui9CJmDO5yFh1y7sLsCy2fox4ENlnliT01O1RDMkJV4q
	 6UikMZcLe602j/aWCmF/ZJE8q20dXDtLTSW8svJRt7t4MfJcJWKctAk7hWhiiDe3tb4cr
	 4MJrAMA7rIVJ9ybx1PBPrJQFI9wTDOS7yFVZwV380I6VWxOCvyYib8vrr7eduCgNV9zj/
	 2OTEen6dXyLnoVlOgdV5VkMIv51qUGveZwJESXuSxJwD47VnAV/BhNG05WjRVdvwhsdtR
	 ChZ3nwrs5170j4z5CXODxMted+4+2W5s9gq83pC7gTR2w/bmXHXO20Jj1Vgv/FzLViw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9E84D1F000D9;
	Tue, 22 Dec 2026 20:53:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797972829;
	bh=466Q4PqCn2YaUfXkjLqUPGoBFrgyFPj+93c6SnrTRXk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=WkQEUakFvY2rJBjWGieoBHNaBXaTrOmtHHX1N5c7lp4U3ysJvEd0b4klQFTeqxSB1
	 p5YRMs9tHL7eyAlGtWCLdB9pxsDrPDTy6KJJNvV0u828OFfiR55Z9jllYkHoLIi3Ky
	 ryhj5QW/s28SlTfgLmWGVxG1UR68VYPAAVUOt9T3t75kJ+WVC9RwdYuTlpH/lwg7mM
	 DcgK+hopJtTjoLBWLAZ2xuHRXC6ABuQIZVtfGYoz1QHnKbMtuSlNZG4mW/IlMUzV0j
	 8x5j2ZpR9kWM0kIayMP8eAKpwTPiTJBp43VJle7DoqWav2INS0t1JLfZT0PhcyUcGN
	 f8/6klEcftODg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1474856ACA;
	Tue, 22 Dec 2026 20:53:48 +0000 (UTC)
From: Jens Glathe via B4 Relay <devnull+jens.glathe.oldschoolsolutions.biz@kernel.org>
Date: Tue, 22 Dec 2026 21:53:35 +0100
Subject: [PATCH] clk: qcom: branch: only report branches as enabled when
 they are running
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
Message-Id: <20261222-clk_qcom_branch_enabled_only-v1-1-8e2870bd5ba1@oldschoolsolutions.biz>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MUQqDMAwA0KtIvleoQRx6lTFKm2Ya7NKtBdkQ7
 76yz/fzDqhchCvM3QGFd6mStaG/dECr14WNxGZAi2OPiIbS5t6Uny4Ur7Q6Vh8SR5c1fc3AYbo
 OEcnaEVrxKvyQz7+/3c/zB/g9IARuAAAA
X-Change-ID: 20261222-clk_qcom_branch_enabled_only-4eb974d2c006
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 Ethan RAMSEY <132889564+3thanRam@users.noreply.github.com>, 
 Jens Glathe <jens.glathe@oldschoolsolutions.biz>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797972827; l=5119;
 i=jens.glathe@oldschoolsolutions.biz; s=20240919;
 h=from:subject:message-id;
 bh=Y67vLLRNvB5jxooyDyelp4K+OxqiIGCdaGqivgTQu9c=;
 b=qwOsGumSh9n7j6YO/SidRBLGSEOghlls+CB02EsoqJmvOwt0n5hw/avj8lxmPXfpQO+ZsGGCY
 DZknKdRnuy6DTyj9aqXQuhtIHYyA8zbD/dSglM5IWmyhBFiF7SE/5Yl
X-Developer-Key: i=jens.glathe@oldschoolsolutions.biz; a=ed25519;
 pk=JcRJqJc/y8LsxOlPakALD3juGfOKmFBWtO+GfELMJVg=
X-Endpoint-Received: by B4 Relay for
 jens.glathe@oldschoolsolutions.biz/20240919 with auth_id=216
X-Original-From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
Reply-To: jens.glathe@oldschoolsolutions.biz
Content-Transfer-Encoding: 7bit

From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>

clk_branch2_ops and its variants implement .is_enabled (and
.is_prepared) with clk_is_enabled_regmap(), which only reads the CBCR
enable bit.  Firmware can leave that bit set on a branch that has
stopped since, e.g. because the PHY sourcing the clock was reset before
handover.  The clock core then treats the branch as enabled in
clk_disable_unused(), clk_summary and clk_hw_is_enabled() /
__clk_is_enabled(), although CLK_OFF in the same register says that it
is halted.

This was seen on a Dell Latitude 5455 (X1P), where the UEFI leaves the
enable bits of disp_cc_mdss_dptx3_link_clk and
disp_cc_mdss_dptx3_pixel0_clk set while CLK_OFF reads 1.  A consumer
that uses __clk_is_enabled() to find the clocks left running by the
bootloader, and then takes them over, ends up calling clk_enable() on a
halted branch, and the halt check of the enable path times out:

  disp_cc_mdss_dptx3_link_clk status stuck at 'off'
  WARNING: ... clk_branch_toggle

Add clk_branch2_is_enabled(), which additionally requires the branch
status to report "on", using the same check that clk_branch2_enable()
waits for. The status is only consulted for BRANCH_HALT and
BRANCH_HALT_ENABLE branches that are not in hardware clock gating mode.
Voted branches (the enable bit is this master's vote, the status the
aggregate of all voters), branches without a usable status bit
(BRANCH_HALT_DELAY, BRANCH_HALT_SKIP) and branches under hardware clock
gating keep reporting the plain enable bit.

Use the helper for .is_enabled of clk_branch2_ops, clk_branch2_aon_ops
and clk_branch2_mem_ops, and for .is_prepared of
clk_branch2_prepare_ops. clk_branch_ops and clk_branch_simple_ops are
left alone.

As a consequence, clk_disable_unused() no longer clears a stale enable
bit on a branch that is halted when it runs.

Tested on a Lenovo IdeaCentre Mini 01Q8X10 (X1P42100) and a Lenovo
ThinkPad T14s (X1E78100).

Reported-by: Ethan RAMSEY <132889564+3thanRam@users.noreply.github.com>
Link: https://github.com/jglathe/linux_ms_dev_kit/issues/105
Signed-off-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
---
 drivers/clk/qcom/clk-branch.c | 38 ++++++++++++++++++++++++++++++++++----
 1 file changed, 34 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/qcom/clk-branch.c b/drivers/clk/qcom/clk-branch.c
index 444e7d8648d42..68c7f31e7fd6f 100644
--- a/drivers/clk/qcom/clk-branch.c
+++ b/drivers/clk/qcom/clk-branch.c
@@ -59,6 +59,36 @@ static bool clk_branch2_check_halt(const struct clk_branch *br, bool enabling)
 	return (val & CBCR_CLK_OFF) == (invert ? 0 : CBCR_CLK_OFF);
 }
 
+/*
+ * The enable bit only says that a clock was requested. Firmware may leave it
+ * set on a branch that has stopped since, e.g. because its PHY source was
+ * powered down. Report such a branch as disabled, so that "enabled" means
+ * the clock is actually running.
+ *
+ * The status bit is only consulted when it describes this branch alone and
+ * is checked on enable anyway: not for voted branches, where the enable bit
+ * is our vote and the status is the aggregate of all voters; not for
+ * branches without a usable status bit (BRANCH_HALT_DELAY, BRANCH_HALT_SKIP);
+ * and not under hardware clock gating, which may halt the branch at any time.
+ */
+static int clk_branch2_is_enabled(struct clk_hw *hw)
+{
+	struct clk_branch *br = to_clk_branch(hw);
+	int ret;
+
+	ret = clk_is_enabled_regmap(hw);
+	if (ret <= 0)
+		return ret;
+
+	if (br->halt_check != BRANCH_HALT && br->halt_check != BRANCH_HALT_ENABLE)
+		return 1;
+
+	if (clk_branch_in_hwcg_mode(br))
+		return 1;
+
+	return clk_branch2_check_halt(br, true);
+}
+
 static int clk_branch_wait(const struct clk_branch *br, bool enabling,
 		bool (check_halt)(const struct clk_branch *, bool))
 {
@@ -168,20 +198,20 @@ static void clk_branch2_mem_disable(struct clk_hw *hw)
 const struct clk_ops clk_branch2_mem_ops = {
 	.enable = clk_branch2_mem_enable,
 	.disable = clk_branch2_mem_disable,
-	.is_enabled = clk_is_enabled_regmap,
+	.is_enabled = clk_branch2_is_enabled,
 };
 EXPORT_SYMBOL_GPL(clk_branch2_mem_ops);
 
 const struct clk_ops clk_branch2_ops = {
 	.enable = clk_branch2_enable,
 	.disable = clk_branch2_disable,
-	.is_enabled = clk_is_enabled_regmap,
+	.is_enabled = clk_branch2_is_enabled,
 };
 EXPORT_SYMBOL_GPL(clk_branch2_ops);
 
 const struct clk_ops clk_branch2_aon_ops = {
 	.enable = clk_branch2_enable,
-	.is_enabled = clk_is_enabled_regmap,
+	.is_enabled = clk_branch2_is_enabled,
 };
 EXPORT_SYMBOL_GPL(clk_branch2_aon_ops);
 
@@ -195,6 +225,6 @@ EXPORT_SYMBOL_GPL(clk_branch_simple_ops);
 const struct clk_ops clk_branch2_prepare_ops = {
 	.prepare = clk_branch2_enable,
 	.unprepare = clk_branch2_disable,
-	.is_prepared = clk_is_enabled_regmap,
+	.is_prepared = clk_branch2_is_enabled,
 };
 EXPORT_SYMBOL_GPL(clk_branch2_prepare_ops);

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261222-clk_qcom_branch_enabled_only-4eb974d2c006

Best regards,
-- 
Jens Glathe <jens.glathe@oldschoolsolutions.biz>


