Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796765716;
	b=u15rqfyqts4LYt09AIMbiScNbs+LAL8DPsaE2EtWZSEooQIOC9EWXNNphMxzdMfFp6H6
	 vHYkha2yRC0X/7xj0twC8Gd9gB3vfrGukBYx2evZ+tpWqxiozF+LAimhOt8GKmYtZNM6a
	 An7w2qSzMYtx8hP9xp7Mntrr7LV4pSO42C22UKta+blCZDwzZDgyI2tgTXCL+G49ws9HZ
	 uynHN7MCuwC0aBCf0tq9aV00KnJi1gPotQeKnAqMzkdKtx7Nwodn5n3G25WU9M8ds78w/
	 MFJpD2e51EDRGORBHYkOmrFsFolGwxWjd0Hn8oqeuHUmgkokx+cGoJqUrN1Pq5K4UtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765716;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=TZf/uZmRdXi2O+J8njYxtk6OYMO70rLeJZfsJT3Gl3A=;
	b=Gi0Lawaj/asyPgLkDMUQxxuSLgp8CYtVnldBtpCrPanJ+yWhSatWyxwg/5qRMaN31hst
	 uBnM7IDZKsY3hKl+bFXl+232kgYsm+Oc6ay2xrILx1xzKhPhuGDXTFuzp0o4hwyGhMrSK
	 /5Ju3XoiSfydV2M3O6Fe9XMb/WR0g4M77eUN16KiIX3nKdTzuAnPXHUdbYCa5A8YNvVJd
	 unL6XlJBRtQl7TKlIQp8V9kPLFbGC1JrSGy2Puk6D4oJrNW7m09yV02DZy9iY3fk3pw4q
	 H9He/L4+G6nqZFKteIyrMTEh2hZ160muI43jN5Qa71gf1AXHXlnI6AOJJ4OSwA2f1hw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LUj9NGSZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4193606A680
	for <linux-clk@vger.kernel.org>; Tue,  8 Dec 2026 21:35:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LUj9NGSZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796765715;
	b=y8KhB693K+kMPndO/7KfTz+o+/szd7RO5+gdhaXDrjVrXxOjJgWw34uxkAH5XWBEctwE
	 lZjwZO5uz3QLz1d6q3GqzTzARvfUwXlzbflZBU2Us1aDS9kqAORX2ml3arS3O7OR3cZ2q
	 TsRrqw1vZLJ0yNumyvy8WLnV4J5Dubm52fUv3oUcEshY3GqqbakRATfG9nsNSusfTkfQ4
	 aaGR0UCfwXGDaN8ebcM/tggNN9oqp6A96P/ccf8dP1cewOB7cnPnLqxCsAtQiJwXzjjnz
	 ac8Qu8jYzXi+BUzDNEinZ/doweeG09FpXUXSCcVPJHKdgqvKM8qW2Opjehn08Kik3dA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796765715;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=TZf/uZmRdXi2O+J8njYxtk6OYMO70rLeJZfsJT3Gl3A=;
	b=HE+/4u+uS98E0Gex4XC5kRd6ixCgV/SH+8OiRCoh2MKLMi8YMrxpwjfM2zWZN0WXH5j7
	 3CE15Hlb4P4nraE2xF+0TygidTlliptQnV52YryA7tHy48R4Gg+NB/YLaFwIgERdXLKB1
	 LBoNpmQ7TiGDghgU26VVrX1uRPppJW/s2kWSBg9GZoPy2uGx5QEVms+qQLvi7YYOiA6jJ
	 pxuFdEzV1X2nmj2hlaeljXqW+UGW+ZY87gy0x25biNJOuOsK1DaZHedG/iUwi4EPsJYi4
	 kQVFQYMI49JeJSlHhyz7xN9ahqh8+oBZuC+rS9afwwZKXMe6BIPy/+1+QUI8IYHGr0Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 335381F00936;
	Tue,  8 Dec 2026 21:35:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765715;
	bh=TZf/uZmRdXi2O+J8njYxtk6OYMO70rLeJZfsJT3Gl3A=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=LUj9NGSZq7eLMZKyJopL4t5LKloO91w/qBPNpm2s14/WplwuQfkSrL/PTKo2mM0fG
	 AR0I8Adrapvx5FWHW2UiAjEq/Cy4hz7TFhClX1+eBpalfwt4hwcJ/Z+3NCZ9HxcrDN
	 dmfzOteMl56HW6JZJgVubJLgOL/tZF4LV870LzaUNqLD1BJ2pzeOzNOh1+5yE21XG3
	 Br10lYo2duvEwz+QP5HByhvoT3xxZUX3kNGJWvb6Hn2eUFmlSIhGP15TvdMm1IA6pj
	 +X1tb/1NCz+abRh4Ftryg0gdfCn0rl393MQRG1bNt50Mi7gc2G/IslxvNpuCsg77zK
	 ULe2/LU2don6g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AC463515DF;
	Tue,  8 Dec 2026 21:35:14 +0000 (UTC)
From: Lorenzo Golluscio via B4 Relay <devnull+gollusciolorenzo.gmail.com@kernel.org>
Subject: [PATCH v2 0/2] clk: Skip parent enable when reparenting unprepared
 orphan clocks
Date: Tue, 08 Dec 2026 22:35:13 +0100
Message-Id: <20261208-clk-orphan-reparent-unprepared-v2-0-d961c19c6cca@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIABF4GGsC/42OQQ6CMBREr0L+2m9oi5i48h6GRVs+8BVb0gLRE
 O5ugQu4m5eZzMwCkQJThFu2QKCZI3uXQJ4ysJ12LSHXiUHmshQyL9H2L/RhSB4GGnQgN+LkhkP
 XqIyQtVJlcTUKUkkyGv7sA4/q4DiZJ9lxa90SHcfRh+/+YBZb7u+xWaDAxlwKIkFa2vzevjX3Z
 +vfUK3r+gNvs4lu3gAAAA==
X-Change-ID: 20261206-clk-orphan-reparent-unprepared-3b12d33647b3
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Brian Masney <masneyb@kernel.org>, linux-clk@vger.kernel.org, 
 Lorenzo Golluscio <gollusciolorenzo@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796765714; l=1765;
 i=gollusciolorenzo@gmail.com; s=default; h=from:subject:message-id;
 bh=9tA2mQp23AdTM3tQIKMsCTy5nLBzgz7QX6xBQ58oyUE=;
 b=e6xyCSnEUDb2l7oLhVVcSX6Q7UMxFTKg10KmNAelOlVFL9AQ04C5kBi0Ahp21mmK4WlEvVCY0
 oVBSofRociHBW0FAy1z26PGEgKPmZxgwc20U11vkcyk+JoFHYAWPYku
X-Developer-Key: i=gollusciolorenzo@gmail.com; a=ed25519;
 pk=vjvEHm9EM/iCs/65F4jmg3XrFaZZvYGvZQRkjy5izFE=
X-Endpoint-Received: by B4 Relay for gollusciolorenzo@gmail.com/default
 with auth_id=1767
X-Original-From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Reply-To: gollusciolorenzo@gmail.com

When an orphan clock with prepare_count == 0 carries CLK_OPS_PARENT_ENABLE,
clk_core_reparent_orphans_nolock() currently calls __clk_set_parent_before()
and __clk_set_parent_after(), transiently preparing and enabling the newly
registered parent even though ops->set_parent() is not called and no count
needs migration.

Patch 1/2 skips __clk_set_parent_before()/_after() for unprepared orphans
and reparents directly under clk_enable_lock(). Patch 2/2 adds KUnit tests
in drivers/clk/clk_test.c covering unprepared, prepared-only, and
prepared+enabled CLK_OPS_PARENT_ENABLE orphans.

Verified on Qualcomm SM8750 (OnePlus Pad 3) and with
./tools/testing/kunit/kunit.py run --kunitconfig=drivers/clk/.kunitconfig
(154 tests: 150 passed, 4 skipped, 0 failed).

Tooling note: patch formatting, KUnit test drafting, and upstream linux-next
verification were assisted by Antigravity (Gemini 4 Neon).

---
Changes in v2:
- Add a comment on the if/else in clk_core_reparent_orphans_nolock().
  (Brian Masney)
- Add a separate KUnit test patch (clk-orphan-parent-enable-test).
  (Brian Masney)
- Link to v1: https://patch.msgid.link/20261206-clk-orphan-reparent-unprepared-v1-1-fb54ee1ea2c0@gmail.com

---
Lorenzo Golluscio (2):
      clk: Skip parent enable when reparenting unprepared orphan clocks
      clk: tests: Add orphan reparenting tests for CLK_OPS_PARENT_ENABLE

 drivers/clk/clk.c      |  24 +++--
 drivers/clk/clk_test.c | 239 +++++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 254 insertions(+), 9 deletions(-)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261206-clk-orphan-reparent-unprepared-3b12d33647b3

Best regards,
--  
Lorenzo Golluscio <gollusciolorenzo@gmail.com>


