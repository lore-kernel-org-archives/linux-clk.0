Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796765716;
	b=LRSmCxPWttchOLUD/1TiN91ScRCS/sm7F7FTFLcs7iaRQygBqWKX0a9Jt2mm/VQd8ssY
	 DLaM6ztyMRwv1mzjt44MCyQ4y8LkjF3TWwi9kZWTzj2bQd9nvDoPRrrJbTZT3REWOxqaI
	 0+oGoZwoU1RtdPFJiKvgQ6zlHAHbOgLIpcvGEAEf/b7As49Xrh44kLZw2A6Qh9nN+uKLZ
	 9JARc4FkSAQraCHRchh0+QPwzXbzTxYy97vUIwZttUQcqaVwV1+o7/KudUH9cgE8fv0KS
	 yY00tzur+OiBOv2Dj6nCMmH4PPwPU5SNKDb+5BDRSjKatctg1BXodmlO7tIsKUq5RSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765716;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yYMYtXvC1ygwDDlMRm5BCwDOSHWGdfmwy5JkcAaJ2HU=;
	b=oKw80FVG2ZHNM7Xm7N9tC0E2cjQYskIAnKUV1cBnPfywXuG4wtIY73HahKdUL8xkcCYU
	 Gg5zY0QP9rAwPWYk93+1i9TE2EN30447VEr7YkXivVoVcaD71F62f/vDq9HcfGBvXh8hg
	 b6p0VG7x3MfwbrEYIUhbX4JeZ/8NtYeYo2PfH+mEn6r6/WHFz2yD6hUFVj6DmCyrbEYaW
	 LXsaKC48GYv/yRL0iyZ9jxBUTgmsidGHM66Ei2kygd4au2Q56vftXk1Im3fPml3w4V3jO
	 CaadF3htpvvHAGmwqsMdrKWSz6zLCImO32YlgxekK7p373gDcR/uIUSn0oj+oePeO5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gkmaLLax;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55E7B606A31D
	for <linux-clk@vger.kernel.org>; Tue,  8 Dec 2026 21:35:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gkmaLLax
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796765716;
	b=IbbXY044mpyA6EkvTal7c5nimk0W6PAbhZ0vUfUgxOIawBQZoxza9r5Rk2SXIBGUipO9
	 KPI4iEs0nZADvcGKH7DhqxuNyFjMBr8lyT9MC0QC7of7Zy8Yvs3RKH5CiTm4/mEZv7tFy
	 LaicKlNfkK5ErHUz8+SxGx35IIUdpqk1O1fPvwttLoDzR0Km4G5A1qidP/JjJ52I9J28A
	 FWKHXvohFuGOhzRQJT+ne5DfnsgFTLNmOCl0GgejUcdFRLKXuQ0dlyN7i14z870W4vF4c
	 mo5+TDBhc8sw8nqNmkfdheUF103idj9T/riIx0qrmXmX8u4ysWvEg4Gkc9NIAEUHOug==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796765716;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yYMYtXvC1ygwDDlMRm5BCwDOSHWGdfmwy5JkcAaJ2HU=;
	b=SrgsZR8bAtHICugN3TbWBwBeq2cLGYaw7xi1krcJamHAAG0CEcyY3opPzOmxP4blzRMW
	 W/FOWKo1g2oILazkwArV1nstC01HmGbX9ctbZxJ5d7hgMY+SohJy0dLLdq39JPMBaYje/
	 28uuQWEn1jTF9tCgkNV4NgerkFIi9RSJP8TorZCouP9qJn06CyLH3dW4zMoPCRejIn1Ed
	 zGPp5UO9Pu0bGV5imEvgyeop3CsaLvCCa1KitA9g7/jha5vwZQwhYkwwjB0kcdWKsCTN4
	 sAlfGn2YYNw+46p/TPfJavLCaQ6bAu4/1i4jnZDSvorvv9bwDuE7xETJ3YJgDat0Mgg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 72B121F0092B;
	Tue,  8 Dec 2026 21:35:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765715;
	bh=yYMYtXvC1ygwDDlMRm5BCwDOSHWGdfmwy5JkcAaJ2HU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gkmaLLaxdUgcfwT3jz9jhD/pirVuG/637K8F9EonvLgfNhQcftVPY20C+mZ6VPwzf
	 exEjxE/E2Ir56pqrCrQHYrDUCtaL9164GjVTn6fVRBgb/XAEW53DgzJYOImiLZH4+E
	 lw+nRQOf/NGDV9/aJrV4uvgNPaPTp+ykvi4Z5t4rOBYzuAvrY0Zh5JXZkKaciGPwm6
	 h4CREuRo/fRnEF239URCjG5WmmokMVIEr8MKnLBYdjHjLF1kC8WLkazVppygAzKiiH
	 I1Ca2EqIK9tNPcsDUnXLYv/37EHLpFffUcsSnYPcLGfKs4mRIvLwngRT7++RFzHlUE
	 cf4mvF6tT4F0w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F2A3C515E3;
	Tue,  8 Dec 2026 21:35:14 +0000 (UTC)
From: Lorenzo Golluscio via B4 Relay <devnull+gollusciolorenzo.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 22:35:14 +0100
Subject: [PATCH v2 1/2] clk: Skip parent enable when reparenting unprepared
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
Message-Id: <20261208-clk-orphan-reparent-unprepared-v2-1-d961c19c6cca@gmail.com>
References: <20261208-clk-orphan-reparent-unprepared-v2-0-d961c19c6cca@gmail.com>
In-Reply-To: <20261208-clk-orphan-reparent-unprepared-v2-0-d961c19c6cca@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Brian Masney <masneyb@kernel.org>, linux-clk@vger.kernel.org, 
 Lorenzo Golluscio <gollusciolorenzo@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796765714; l=2781;
 i=gollusciolorenzo@gmail.com; s=default; h=from:subject:message-id;
 bh=/jeAmAS6R/cKXAY04P5HW6mrjaymsZUeZr9PQWyCwfg=;
 b=HOc3wQvzt51oPGe5y+2sQ2KBjOeRJQmtmzDR+LMQ5O8m1UIwvEYcCO5XloaBqmjDTfUeVMgcb
 d1oLjNTa+G/BxBkjSDt/kdXbTXi8v+C3JdXuVeN77Q4RDJDgIjfmlpo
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


