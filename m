Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796585576;
	b=qH7Xjb7qT4KRqu8ylE7lsiGmVYNrQAmCobvu9A/Pq7IiwW9HQ3SRBCbLLUw7bAJGajR3
	 Yqe34HtjRBvsvnACwzjMUWLWFMx+jkIUd7dkUWpQbKfBUtkC3ixR6XKxVi9OhaIHG6Yv2
	 7Z7SgMJ/IrdVM/4khQfSRtEzF26zTjEM6QAPj1VQkIRmX+hkp4gu+0t9t++RwwtnFpoDZ
	 uDqbihcdAEPUCAuZkFArfUm07kz7gKk73Pwn/ICVNJ42CrzVvXAlCXWD7IZ2RJ754dgkO
	 Xcx5kD+UZ0pq+WX70K9lsxXWe2M4jLQpG6Xn7Hh/XW9NpFNgcDo3QvAmG2Y5IQbOBRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585576;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fsFBLYRBFSPV8pTRaYosaDn1AMROiY+GaLySWHR0+e0=;
	b=Z+Atch2uAd29NvJGVrzQspQ1loKoDcle8tY4vIL3wVHYajx89hf16vy6xRY5p6Bi5ADM
	 pQ+y+PE6v2OxnxS1J84U5NiSfC9CTmtGJrmsHyvLqgSHmjhkteiAf7fdSKIQcd4i58XaR
	 vXZbA2ZHhT9yj0OglIXYWXPrtZ4kw5Wvr9jAWhANqpJftbuOkweoXtTM7Ci3TE9EoOdRS
	 OodzvllF6gQvaC3OHaO/lSya+GWkaYdU3Gp/1dZiJ1X1ptsxgvRMBZuIDkcRS7LvVCxeM
	 hxOyRuD1A9PPy8JV8QEtuY916Gk7LouaOwW/JSydabk2KfmlD5UeKHCgLcJoArzgqVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZOZzYwV9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC13606A31F
	for <linux-clk@vger.kernel.org>; Sun,  6 Dec 2026 19:32:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZOZzYwV9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796585576;
	b=UPWJKRrTLYvCVeguE+wr2tWJZdM3jruT3qXyBx/NKjaPf4iDX+JRhDHP0cMPdiAgGAqH
	 MrlWawyBvm6OiDZ4K+VU92iVtOmcDiMMgQsHDQlXZL01SchMytzD63wBjuzYFmglGov6f
	 +jg7lUZi21FJXUbZaVr7WcTtrQTP4l8AnBlH2vxfO48/XG/Hv1Gh4sNQuOGIwl3E3NVd2
	 WszzXfIaPNtFgoeImEuJD0MH/9gxiDuxQzgWvaGw/+S96Y89EalVAFWoM9WgdtdD/eGxM
	 srodFlKqQj51IGr+kKcmsUbwGRAAaYYjWBsVY9ISeqMNLYFf5hODf5TcO54O3kp6jWA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796585576;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fsFBLYRBFSPV8pTRaYosaDn1AMROiY+GaLySWHR0+e0=;
	b=ZLdfMyWbeih4VepMQSHvPrE06+ciEsr8DPBs1k9UkluurAV/a+geLZynJqd/ExzK8FWZ
	 TAGUTCBLaRivC/Go44NRK12zS57ZSWBa2RM4MkZaL6emYmoaYMFNcOnQUHOZXJXCOMB2N
	 ht8JIW8fGEihh9sodVu45XURISqUQxEZ1KfEAcWjNxK9oWTB5UE1RmI5qg9J905mcCDAo
	 YXD9XDsKpiYA0232rwaUdYgIr2Y1rwI4nz54lGhW9/drKfvKdM5Glu+H3mBVqOt+STzQi
	 dKF/oxUTBxuq4WfF5CYRLeAyOYbCUKw0AalxIdTsXAZMBjD+2XM+0hbHOp+4MXqJwmQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 009951F0092B;
	Sun,  6 Dec 2026 19:32:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796585576;
	bh=fsFBLYRBFSPV8pTRaYosaDn1AMROiY+GaLySWHR0+e0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ZOZzYwV9JBQb2sUlNjSki1rBbYnTQmC3TPDEGvEHz5E6o4wi2VxM+yNSPw9zGeuH5
	 wGI2J1WfHYaG0mZcdNg1bz0BCb7h9revk1T+f/QPywioVgSYLGDMhlCAvyPvqGlP7+
	 mcI+BODplz4GlfeX2y/pRaoamY8QdM0ljACnSFtUpZVQt3krUEcKucH88l2LTuy2BG
	 lF4C+GEJUD9mz4/CetP66dgN/hn4S9g4rTFUQefEAlY/bvLVB/gNK05b5g6wtK83H3
	 66ntTg7+2WSMjcNqvYv73OlWduYtO8nYV0pwYCII9miOqQmsULJD/HubBW7gnBW4+W
	 xGjbFMPhhPMSQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8938B50882;
	Sun,  6 Dec 2026 19:32:55 +0000 (UTC)
From: Lorenzo Golluscio via B4 Relay <devnull+gollusciolorenzo.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 20:32:52 +0100
Subject: [PATCH] clk: Skip parent enable when reparenting unprepared orphan
 clocks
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
Message-Id: <20261206-clk-orphan-reparent-unprepared-v1-1-fb54ee1ea2c0@gmail.com>
X-B4-Tracking: v=1; b=H4sIAGO4FWsC/yWNQQqDMBBFryKz7oBJSoRepXRhkmk7tsQwURHEu
 zutu/948P4GlYSpwq3ZQGjhymNWMJcG4rvPL0JOymBb641tPcbvB0cp6lCo9EJ5wjmXcyd0wdj
 knL92wYFGVDx5/R/cHyfXOQwUp18V9v0Aq4pvrYIAAAA=
X-Change-ID: 20261206-clk-orphan-reparent-unprepared-3b12d33647b3
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, 
 Lorenzo Golluscio <gollusciolorenzo@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796585575; l=2672;
 i=gollusciolorenzo@gmail.com; s=default; h=from:subject:message-id;
 bh=ucy6HJNZYCZCDakr6W+MraidwvbZ0XJG6/ct3gepN+k=;
 b=z36DCuvj/iFUhxvxaA0TGQVPRftFNcK9/de3JVXrLlI7czqIXHnZP945JAfD8tMd8K7EhDMrW
 361ILKHIIvDDJbS0wFBEGXfpH9HdzXJkk6VZ70gpDlHNAsCaeVLvMNK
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
Verified on Qualcomm SM8750 (OnePlus Pad 3) where unprepared orphan
clocks carrying CLK_OPS_PARENT_ENABLE no longer transiently enable and
disable newly registered parents during clock-controller registration.

Tooling note: patch formatting, upstream linux-next verification, and
changelog drafting were assisted by Antigravity (Gemini 4 Neon).
---
 drivers/clk/clk.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 4f6396725..480bec4d7 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -3957,8 +3957,15 @@ static void clk_core_reparent_orphans_nolock(void)
 		 */
 		if (parent) {
 			/* update the clk tree topology */
-			__clk_set_parent_before(orphan, parent);
-			__clk_set_parent_after(orphan, parent, NULL);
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
 

---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261206-clk-orphan-reparent-unprepared-3b12d33647b3

Best regards,
--  
Lorenzo Golluscio <gollusciolorenzo@gmail.com>


