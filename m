Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796915711;
	b=bKiNMvE0PY+1JNJembvRSj3gjTrSrueQJsqzf2SUNLcqqgYunwgsN+Hz6q3ZLAdtJIym
	 DXWU9S7UvcayM9PmhCdl3bp00LqavnOy7biLqMkohKi6/HzlT4vp2JWLmkSmP6honUuCp
	 H2rUC8w+4TV/wpsDrXdB1PqKJ3EA70j9Q+Ht6Q5aCvPn4H4NHsb+dnlI7V9HWDCXJasP7
	 /mdH5iEhPxMqVZwnQ4rOVkZ7e0qX8FzJWXzLCAo4az95ZFTsjWzgyAX34hALta5R5tfIw
	 ZBjeoR8MxHjZMDCbvdmwhgBwOPfnr2Qm30328PIWtnYu5C4eXFl8HsH8NYMbXt0422w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915711;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=09gVdqUjmq0EnnbYzPv1KL6bXuRBVmu1C/qE5vcv/AI=;
	b=tKkVuQpuKqUoKcOkHgBRzk4hliNYdRvbijJRxByCYf+ZcnzwvxNkjt77ADRLJvwAls8W
	 FAPqnJOq62KlQB4mBseOG09KT0uNdB0qdVbp/ExA+26rJuGdrJFEguTwZ4R042l+eJP2R
	 y+FC5HNxlhyOIO4cCGmyvxmo/KtotUueYifDjgKSYocMlkFZjFerNzpv7Mi7N0qjShezp
	 HO51z2wskYpAZDcvBFTzju2+lQByUREzpM8zq5MIovGFJ/8wedY967BCgT2OYtFWYTmMu
	 O0iJZE1bv2ewYCYkALBkgfQyFliId/FUXUx4TBwsp5mZQve3lfy/TV7q77qAv4QAZrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BC/PVlxv";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44BB0606A325
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 15:15:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BC/PVlxv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796915711;
	b=kgWoxnxHF+9bPTZQpbfxD0jJ91ujPO3gS0WxNan4/Nyp9Q7qhs5LycejEWQX3vmu88ql
	 gHkA9bzljD+xa0Sak9bkuNkvPCiYYraw2nuKtmeFQ/bKoMauWuKw4a3n7Qn0U48UGqk1E
	 KxS1hTzVpGbi4h8VU3VhDZ3kDOi/VXadmM9SxpKrTKRzAAnsw6RcN1HIjQN1Qs5UFI6x1
	 YuvZ691pppH0PaF23M/Xwuefk809zXuKPCQwWs9qXr+w44KDyu3MUHfhlqDHDn4BRaWjG
	 xIff+csB5QyhodWL8jxhUBq54AEO30+9Rk5q94gAPkhxegfx4jl2+zN+2o0//zII3WA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796915711;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=09gVdqUjmq0EnnbYzPv1KL6bXuRBVmu1C/qE5vcv/AI=;
	b=OzvDVEJE+pBvALK0vyeBmFb2qFRgOY2aUQIAulWT4FPH9rL11V5BdUzJD67udYPRWwF/
	 aDj7zviZvE2JolvN4+ygmYj+LzsPfvMGXojyKwPNhk+KK+Ou6quThsGVTn1mZw80e2enZ
	 natKeQtYEihUYAfTbsRS2n1sYStKbGgJXFVJuRMbqNJEhN09oJeDmub0OhhNiqG+85X/T
	 8RC/uMFLN8s5C41+Byzwql5tM/acAkg364KQKmuvCwcqIZ918D7JJwCFD5MyAeFtXCtRL
	 +S3CGdE243n4lzsxnv+bAD45hfVns7FjoiIx00/Ai6hkH+uYjNaxcek4s/einbVWz8A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 995011F00A14;
	Thu, 10 Dec 2026 15:15:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796915711;
	bh=09gVdqUjmq0EnnbYzPv1KL6bXuRBVmu1C/qE5vcv/AI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BC/PVlxvYaFZRbDnyY1ExNxR6PsmZaiGDYnQm1SW1n/+WPLZZyoKep4FkzrZZb8nf
	 NRBSBSuIP4R4IWM9nKEKvKxureUrH3k9+abVIBjvu6JGl1hutbSLefha6uLE5dod73
	 siICOO0lf86Lg9vnT0T7vytv0+UzDrs/KC6zhOHfLMcPuAMUx9Dt57lBbZMWHbMMks
	 XtnOaoXCAN1ILMsHxSNmfdV+ebL1BAquwdyobI76bSYKUYNK+YV1u+P6NuvrD2hTZI
	 VehOKbdUz32RSpg+9G3kC/ABuq66eKvOLlpi7Fpo3bHR4T0tBFmVs8O7ak803PuJcT
	 E9yVjS9P1zRog==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 25D3A52126;
	Thu, 10 Dec 2026 15:15:10 +0000 (UTC)
From: Lorenzo Golluscio via B4 Relay <devnull+gollusciolorenzo.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 16:14:57 +0100
Subject: [PATCH v3 1/2] clk: Skip parent enable when reparenting unprepared
 orphan clocks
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
Message-Id: <20261210-clk-orphan-reparent-unprepared-v3-1-2dc7eb023221@gmail.com>
References: <20261210-clk-orphan-reparent-unprepared-v3-0-2dc7eb023221@gmail.com>
In-Reply-To: <20261210-clk-orphan-reparent-unprepared-v3-0-2dc7eb023221@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Brian Masney <masneyb@kernel.org>, linux-clk@vger.kernel.org, 
 Lorenzo Golluscio <gollusciolorenzo@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796915709; l=2829;
 i=gollusciolorenzo@gmail.com; s=default; h=from:subject:message-id;
 bh=AJaugJFMiTrak4j+0E4hmrMEhWEAvMdGH+XO18Glk9w=;
 b=LNIXoNvVXPKpE6Z4WoZiZaWlY+FPs3n5T9SPXMenHw9xRSWPnGswgQJpcSpxK8KJNYn1kiQjA
 HNscdwYVGgvDGWvxCAK7oBQDoHl097gE9YkchlNVMNjLisQMzE8dUc1
X-Developer-Key: i=gollusciolorenzo@gmail.com; a=ed25519;
 pk=vjvEHm9EM/iCs/65F4jmg3XrFaZZvYGvZQRkjy5izFE=
X-Endpoint-Received: by B4 Relay for gollusciolorenzo@gmail.com/default
 with auth_id=1767
X-Original-From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Reply-To: gollusciolorenzo@gmail.com
Content-Transfer-Encoding: 7bit

From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

Commit 99652a469df1 ("clk: migrate the count of orphaned clocks at init")
reverted commit f8f8f1d04494 ("clk: Don't touch hardware when reparenting
during registration") so prepared or critical orphans migrate their
prepare/enable counts to newly registered parents via
__clk_set_parent_before() and __clk_set_parent_after().

When an orphan clock has prepare_count == 0 and carries
CLK_OPS_PARENT_ENABLE, however, __clk_set_parent_before() still calls
clk_core_prepare_enable(parent) and __clk_set_parent_after() immediately
calls clk_core_disable_unprepare(parent), even though
clk_core_reparent_orphans_nolock() never invokes ops->set_parent() and
has no prepare/enable count to migrate. On platforms where a parent clock
is active from the bootloader (e.g. continuous-splash display paths) or
lives behind an unpowered domain during probe, that redundant enable and
disable cycle needlessly toggles hardware state during registration.

Only call __clk_set_parent_before() and __clk_set_parent_after() when
orphan->prepare_count is non-zero; otherwise update the software tree
directly with clk_reparent() under clk_enable_lock().

Fixes: 99652a469df1 ("clk: migrate the count of orphaned clocks at init")
Reviewed-by: Brian Masney <masneyb@kernel.org>
Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
---
 drivers/clk/clk.c | 24 +++++++++++++++---------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 4f6396725..5add69063 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -3949,16 +3949,22 @@ static void clk_core_reparent_orphans_nolock(void)
 	hlist_for_each_entry_safe(orphan, tmp2, &clk_orphan_list, child_node) {
 		struct clk_core *parent = __clk_init_parent(orphan);
 
-		/*
-		 * We need to use __clk_set_parent_before() and _after() to
-		 * properly migrate any prepare/enable count of the orphan
-		 * clock. This is important for CLK_IS_CRITICAL clocks, which
-		 * are enabled during init but might not have a parent yet.
-		 */
 		if (parent) {
-			/* update the clk tree topology */
-			__clk_set_parent_before(orphan, parent);
-			__clk_set_parent_after(orphan, parent, NULL);
+			/*
+			 * Migrate prepare/enable counts (e.g. CLK_IS_CRITICAL)
+			 * for prepared orphans. Unprepared orphans reparent
+			 * directly so CLK_OPS_PARENT_ENABLE clocks do not
+			 * transiently toggle the new parent.
+			 */
+			if (orphan->prepare_count) {
+				__clk_set_parent_before(orphan, parent);
+				__clk_set_parent_after(orphan, parent, NULL);
+			} else {
+				unsigned long flags = clk_enable_lock();
+
+				clk_reparent(orphan, parent);
+				clk_enable_unlock(flags);
+			}
 			__clk_recalc_accuracies(orphan);
 			__clk_recalc_rates(orphan, true, 0);
 

-- 
2.56.1


