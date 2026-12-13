Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797124427;
	b=F5F6AquGv/qav635EMfMTv5bs1L7In89uXigqcHCMW6utnsIGxZLhANGZezJOiz02qoE
	 FssRHRQl6kCrXuvrVMTPNwy4rMj8RoQsdjUPpR9zINwYh1fy22G9JMlpxkPw9HAcRPmdh
	 L2HsH2zQzGuXSRLYBbzfqroXXHxlIjkVxgf/+8paaH3VPnNGSKQUNLvFzMDDnLRI1xaE5
	 WtLdIW4xzJa2zSx/a3cCapDAqeAGNNO4/IhO98zXRi4d7DlAJcVt1onx1wFkTmgVbckkP
	 PLjNVBScc5xkvdP8ygAfQMSYKVsmS9pKEYsJ9wMKLgPETeUlv1ez0y/KAN2YyE8fJuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797124427;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eFsCdqFrmcZsmV8ntzb+SKlI6YQ0C2Cev9Y2PMSM54A=;
	b=Hil7RU4Cv3yHxIERkppTexus9zsV0wYk38UzqpqoS1iEPdododzmhZ1+caDymnRaxTZ8
	 fsujUcchSW0aBjY32DXPlWOmix1XbPWIbkpqRf6izOc9xhThTgSJtmLlAaJhFKxGoi3oe
	 LXHHtzpc086IUMC7hz0HyS2ktdbDNhXE3yHRxlT9IMfurW4ohXAOu6Ejcyf7e4aFfxaiC
	 7Yl6yazZcWxaoxGoEO5LNRBbtJWJdd5H1jOSISocgUWDCpnR1hO5zWe8jO9a62ITGxcKL
	 xNg5VhW8UEKEm3zrl3QxZN5+ufGhbELgWgmxSThgy0fsRYkVniObjjJeu3tsFBrZ1EQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BPX+Wuz4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C24EB606A31A
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 01:13:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BPX+Wuz4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797124427;
	b=PyJ5DKDi6OvLdn6Y5lGpiZe6QF45yfxa5wnLmQ9qqN+rZKjddaIGvQKObUdK2aNAzMEk
	 Sbv0Cl6E0vQy5jswl/Nz63YFVaGOzHGsdslD54ezmISvTYKkvj9zZY382uVsLvz60vXYT
	 oUl3cSHXLri6L9lj6m7a9EGUUscBDTSx2dsqSmzeiwMmMCA9tgyuKFMU2lgifybRyzDWd
	 EqVVDaBvhF9ZjOYfwIrZlMbIAmTlkRvJP9/QdVcTF9Pt1o4h66BXu18ViXhGSiujIEmtt
	 LcsNaL/7996XpQf19AA2rNJlmvpONQP7wFnUcxS5DftJQYeORm7bKtYw+uFNr7iEPIQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797124427;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eFsCdqFrmcZsmV8ntzb+SKlI6YQ0C2Cev9Y2PMSM54A=;
	b=sLHolmVXHgQ0ukCgxkojh07z2lLjnEGWlmPuXqEMl6QRiCppWWZRzs/RHZGhAV9LImSw
	 MWqsrjuLtO6bfzjz1RPTCkkNVYsR5iemPBJxuz85BUYcaMv80nJxgqIBJfU6I5GhnGtcE
	 LknwgdIy0Qif7xWE+wp9bOfJgIUROazJKMkK/X3pWLJ4t4XyGhLgPk5pBulfKJkzLHVFu
	 aNb/OkNrg30HUp5+wU9DoquypU73Ak1x8YvrG+crUQ5gqBxIaXf6Ng6kpNCEov3FdLyjz
	 4WmCODsnCjiwuNejUnYE4DEogJvbKiQtED8TWBWWvtus7RapHVwfGPAG2RwGyCFVyYA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 22C431F01562;
	Sun, 13 Dec 2026 01:13:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797124427;
	bh=eFsCdqFrmcZsmV8ntzb+SKlI6YQ0C2Cev9Y2PMSM54A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BPX+Wuz4OOp8TpWOIv9J00APT+1EFBQM5F9WwhkUlC/LnqyCTa07avgaqk7mbJ5Si
	 OdP3vWhq8KksQ3asLDThXCP2+sjDnvJmyeXqaSLNNrsLoH+0nN/rkhr6emGyXrRgQQ
	 Kxhy60OfgARKTTW4kpP7FqvS6h5P4YBNsMf4ztJNGkWnFdpyEIjxPkPa/FgdIhBk9E
	 T3+7Tf9gepwLkD0glFyRUT3FSN+gfm4igZUmGpwkwdosLl0yMZC0LXgZeT1WEte5xR
	 yfTLy+QL1YaaFROZhN9carNnonOB7MVu+k+IHMj0JgYcnzlWl308nds5YYF9RVZuMp
	 RTwEZDdmWtZSA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A3EAA53174;
	Sun, 13 Dec 2026 01:13:46 +0000 (UTC)
From: Lorenzo Golluscio via B4 Relay <devnull+gollusciolorenzo.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 02:13:46 +0100
Subject: [PATCH v4 1/2] clk: Migrate orphan counts directly when
 reparenting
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
Message-Id: <20261213-clk-orphan-reparent-unprepared-v4-1-da71f7f604e7@gmail.com>
References: <20261213-clk-orphan-reparent-unprepared-v4-0-da71f7f604e7@gmail.com>
In-Reply-To: <20261213-clk-orphan-reparent-unprepared-v4-0-da71f7f604e7@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Brian Masney <masneyb@kernel.org>, Jerome Brunet <jbrunet@baylibre.com>, 
 linux-clk@vger.kernel.org, Lorenzo Golluscio <gollusciolorenzo@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797124425; l=2825;
 i=gollusciolorenzo@gmail.com; s=default; h=from:subject:message-id;
 bh=9qr8xb1dMFWuaPrvwarGKDqITxwvwyMGHD1qN/Kioec=;
 b=j+UxawZBw8YQkzZ0o06Sm/wqqFlyGHcW1ThQQkNEQRei2Es+0HuqceGWJbUZfSh0lnOd0SW0m
 XYpWDolR1pSC0RMMTOMUI1/cvAkJastjWTuSO01RAJtYMaST5fPLHfe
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
prepare and enable counts to newly registered parents via
__clk_set_parent_before() and __clk_set_parent_after().

Those helpers are designed for hardware parent switches: keeping an old
parent running, holding the clock across ops->set_parent(), and handling
CLK_OPS_PARENT_ENABLE. None of that applies in
clk_core_reparent_orphans_nolock(), where old_parent is NULL and no
clk_ops are called on the orphan. Calling them needlessly prepares and
enables the newly registered parent for unprepared CLK_OPS_PARENT_ENABLE
orphans (and transiently enables it for prepared-only orphans), toggling
hardware state on bootloader-active or unpowered parents during probe.

Stop calling __clk_set_parent_before() and __clk_set_parent_after() when
reparenting orphans. Prepare the new parent if orphan->prepare_count is
non-zero, then enable it if orphan->enable_count is non-zero and call
clk_reparent() under clk_enable_lock().

Fixes: 99652a469df1 ("clk: migrate the count of orphaned clocks at init")
Suggested-by: Jerome Brunet <jbrunet@baylibre.com>
Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
---
 drivers/clk/clk.c | 25 ++++++++++++++++---------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 4f6396725..da3f72588 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -3949,16 +3949,23 @@ static void clk_core_reparent_orphans_nolock(void)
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
+			unsigned long flags;
+
+			/*
+			 * No hardware parent switch happens here (old_parent
+			 * is NULL and ops->set_parent() is not called), so
+			 * migrate prepare/enable counts directly instead of
+			 * using __clk_set_parent_before()/_after().
+			 */
+			if (orphan->prepare_count)
+				clk_core_prepare(parent);
+
+			flags = clk_enable_lock();
+			if (orphan->enable_count)
+				clk_core_enable(parent);
+			clk_reparent(orphan, parent);
+			clk_enable_unlock(flags);
 			__clk_recalc_accuracies(orphan);
 			__clk_recalc_rates(orphan, true, 0);
 

-- 
2.56.1


