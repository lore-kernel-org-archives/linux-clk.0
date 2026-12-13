Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797124428;
	b=FnnYc4Xalgi5/1WQFrv2NY+rx8GXv3BB4VERn0Zs4XiW2KjETs2KdaMBatWHSUAtTLPb
	 PajY84z2BwpBUQbV/KvVWJu7fXrfIROPeS6Yr/MpVxPmuwzNsTfFuFwqF1McJFNIUDXD6
	 4vc2gG59tWHWoOsPhXQab+Rni+F8RUgxLUfdktLYBJqVbsrctWatsVj/9mJSJ4ojTHt6p
	 eIne690V9l49fY3EejcFRZ+BAI6duUQSllLS/suQhgbIO8BmDwBKNzGHL+ugRIIJ6bA2e
	 gs9x/mpuyKNT+xwYfi1OdBG2iCIw3TG8ouSMwuEoiro59b3nx0g6TwPjSQa+jxOWQBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797124428;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=4vUn0YDvWJ+BlIKAt5YHC5FshlKxKi6zUwzTqFzJbhU=;
	b=rOUL04tZuOzMrjfhz6f/2D2ECIJDERqp15J2W4ZxdXrDdzk+dzt8x73jVuGynN6k4U1+
	 de+Hjfjl66WjsYN0mKkVcah0eu/FN8Nwkk7y7sATkaE1aIY79iuLz6n1CIhlkYnW/PI4k
	 QHK6jHkR2lz2loLBbAOAl58LS/IUVURoC3AdY0SWnE8DyTJvtGUD0EFWObvmmDN9ZxBdu
	 bn/fCAMtVnfbB7ZwmbUaqWWNynZgu9oqOQmj+O2EJAfl92Je4OGcf+0e3DZX9X3NyrBcQ
	 9Bc/5k1vrUa7ctEQF71/lSXv4tjYV+4d6tjfFMiDw4MiBMfEQvvDkiiSjaLjyRUGB5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PamlVHAg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E99FB606A325
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 01:13:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PamlVHAg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797124427;
	b=K4x6HxvX9gh5Ben1qfLy+sGLjO0s0AlrZt78x70aSQXx65KULDDu6dWrbRqL37iaG7+6
	 qxSEeWBX+YlV3eO5aPMK7SQktREAf6+M8/wkxk0MLrw5HJGs7AJxQTpXrCYNZU61r0zRs
	 DT1PB/UcGjNQIyPYLbNg2VuOikAkVmFpI8p/eK/L679Yp217BA7bL7Bfp7oUP4jgVcL6M
	 VC36adEY2327KuyomP5xDW5vDDHPjyBzc33GKTvYjMgp9PQdaCRi6jQGnomIZqN3NoVBF
	 WXK4FrHx/zF6fOLf7+nNRd1p2hxGCczGqjvpD6fyw6wzV7rwc2Xk4zzU4L1CjVxDsag==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797124427;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=4vUn0YDvWJ+BlIKAt5YHC5FshlKxKi6zUwzTqFzJbhU=;
	b=PBzAKMidq2ATkvJjJNCLn/1JvkS/pJfDzFcSj4wWYGjRT14dqacNJij69T9KDdLtT12V
	 nt0xrGmJjx88xv9bx/NaNiaOCjPZDlJGnMQfAd1vSgL2kF937mSypqwYA+7zqmzUQUCj3
	 OOKfhLHvnVUIw0dEJT/hwJC+oqcaY82i8oJSTm5jyLm3C25nMaGuE8Vz+t1Nnvc1TyeqI
	 8RKF1pu4t+UDkFl+NKINjw2LSzauKkcN1mL5u81NOh5cQ//YYN85IQAVOCznZaDjzZfCE
	 5p5eoT+myh8+34MJvwcoK6AmVxLD9bEkFRe7bK1BHJAFij0gBytWDlem6OEhb0YiKfQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EA08C1F00936;
	Sun, 13 Dec 2026 01:13:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797124427;
	bh=4vUn0YDvWJ+BlIKAt5YHC5FshlKxKi6zUwzTqFzJbhU=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=PamlVHAgMBFXqgDbz3D2F+cT1C6pzTEYNyx2fpBFRiIovSNVvYQUvWGyyT1ntocXN
	 babyADyyW1M25cv4gAawOkJnm9qPfHO86BiAbA+ikkuez4ddi/HWo/fXo6hMfIlhq9
	 PZGNpnErBBK7QZZ5GlR5MlyGF019603Y/KJicc504gfPEuzpQd3ZjY3fiXmUVjfO0O
	 DUUcoPDMo3mZQiIzlvAT7TpMwTT84mNVZkLl811lNUdlnSyCzRMhfXcggMwLBow/Y2
	 mdbLLKscQQ79AmL91MNocx/kxbmkKcfYxvcQVPuG+w7ehap1vpqexxICE896VqWzj6
	 FOYBLpRKbrVAw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4BAFD5317D;
	Sun, 13 Dec 2026 01:13:46 +0000 (UTC)
From: Lorenzo Golluscio via B4 Relay <devnull+gollusciolorenzo.gmail.com@kernel.org>
Subject: [PATCH v4 0/2] clk: Migrate orphan counts directly when
 reparenting
Date: Sun, 13 Dec 2026 02:13:45 +0100
Message-Id: <20261213-clk-orphan-reparent-unprepared-v4-0-da71f7f604e7@gmail.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAEnxHWsC/43Ou27DMAwF0F8JNIeFSLnKY+p/FBkkik6Uh21Ij
 pEi8L9XjhejS7rxgsS5fKosKUpW+9VTJRlijm1TQrVeKT655igQQ8mKNFkkbYGvF2hTV3aQpHN
 Jmh7uTTfPAYxHCsbYauONKkhZ1PHxKvg+zDnf/Vm4n9Tp4hRz36af1wcDTnf/LhsQEGr/WYmgO
 GL9dby5eP3g9qamsoGW3PYtR6Ah7Cwy7tgyu7+cWXCo33KmcBR4I16TIcIlN47jL270+Id8AQA
 A
X-Change-ID: 20261206-clk-orphan-reparent-unprepared-3b12d33647b3
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Brian Masney <masneyb@kernel.org>, Jerome Brunet <jbrunet@baylibre.com>, 
 linux-clk@vger.kernel.org, Lorenzo Golluscio <gollusciolorenzo@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797124425; l=2859;
 i=gollusciolorenzo@gmail.com; s=default; h=from:subject:message-id;
 bh=8iP5XdunraJRwbgf+P8tTSiYKe7e4QMmLNSi78TstCM=;
 b=c/13ngld2WLR7Hfzf+OkgeVZKYNnQ40x8gRcM9m1WGUvXqpF2RqMexAnmzzoW0HC1R6ryf8f2
 nDR7/JbmBNiBYlLCVjNEJcMK4ULB6K4dC0keiQRRT5P7V7RXu7FjOAv
X-Developer-Key: i=gollusciolorenzo@gmail.com; a=ed25519;
 pk=vjvEHm9EM/iCs/65F4jmg3XrFaZZvYGvZQRkjy5izFE=
X-Endpoint-Received: by B4 Relay for gollusciolorenzo@gmail.com/default
 with auth_id=1767
X-Original-From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Reply-To: gollusciolorenzo@gmail.com

clk_core_reparent_orphans_nolock() currently uses __clk_set_parent_before()
and __clk_set_parent_after(), which are built for hardware parent switches
(keeping an old parent running, holding the clock across ops->set_parent(),
and handling CLK_OPS_PARENT_ENABLE). None of that applies when reparenting
an orphan whose old_parent is NULL and where no clk_ops run on the orphan;
calling those helpers needlessly prepares and enables the newly registered
parent for unprepared CLK_OPS_PARENT_ENABLE orphans and transiently enables
it for prepared-only orphans.

Patch 1/2 replaces the __clk_set_parent_before()/_after() calls with direct
prepare/enable count migration and clk_reparent() under clk_enable_lock().
Patch 2/2 adds KUnit tests in drivers/clk/clk_test.c covering unprepared,
prepared-only, and prepared+enabled CLK_OPS_PARENT_ENABLE orphans.

Verified on Qualcomm SM8750 (OnePlus Pad 3) and with
./tools/testing/kunit/kunit.py run --kunitconfig=drivers/clk/.kunitconfig
(154 tests: 150 passed, 4 skipped, 0 failed).

Tooling note: patch formatting, KUnit test drafting, and upstream linux-next
verification were assisted by Antigravity (Gemini 4 Neon).

---
Changes in v4:
- Drop __clk_set_parent_before()/_after() from
  clk_core_reparent_orphans_nolock() and migrate prepare/enable counts
  directly with clk_core_prepare(), clk_core_enable(), and clk_reparent().
  (Jerome Brunet)
- Drop Brian Masney's Reviewed-by on patch 1/2 due to the rework.
- Update the prepared-only KUnit test to expect zero parent enable/disable
  calls, and use a KUnit cleanup action for clk_disable_unprepare().
- Link to v3: https://patch.msgid.link/20261210-clk-orphan-reparent-unprepared-v3-0-2dc7eb023221@gmail.com

Changes in v3:
- Rename the callback counters to *_calls, use a KUnit cleanup action
  for clk_unprepare(), and expect one enable and one disable call.
  (Brian Masney)
- Link to v2: https://patch.msgid.link/20261208-clk-orphan-reparent-unprepared-v2-0-d961c19c6cca@gmail.com

Changes in v2:
- Add a comment on the if/else in clk_core_reparent_orphans_nolock().
  (Brian Masney)
- Add a separate KUnit test patch (clk-orphan-parent-enable-test).
  (Brian Masney)
- Link to v1: https://patch.msgid.link/20261206-clk-orphan-reparent-unprepared-v1-1-fb54ee1ea2c0@gmail.com

---
Lorenzo Golluscio (2):
      clk: Migrate orphan counts directly when reparenting
      clk: tests: Add orphan reparenting tests for CLK_OPS_PARENT_ENABLE

 drivers/clk/clk.c      |  25 +++--
 drivers/clk/clk_test.c | 242 +++++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 258 insertions(+), 9 deletions(-)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261206-clk-orphan-reparent-unprepared-3b12d33647b3

Best regards,
--  
Lorenzo Golluscio <gollusciolorenzo@gmail.com>


