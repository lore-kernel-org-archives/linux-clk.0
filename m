Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796915711;
	b=hnY30nf3N3xWCwFS+ocHREtJv4xc2IE9sW4RRxftxB3106o4mWvL9jDQsNsj7tfj2Vym
	 UE+mG5sjsCbyw6289wmSgANR2EERkiZ+X+QyHobJjpV5tZUA5iVCxmWxi3XHorow+5hq8
	 LCZqpbQSAqj08rdrCmWb/9dLF4UhPDUKCBW0xmy4HMDJI6gYmigfodqJv7Qli7Jzli4ss
	 B3JDJfyxsU90mrZki+oeHxM0aKRdLSyU1p/LZqebdcDUBaDyaRqfaF8nvsVqwZqB/z/c0
	 /B3pAu2GL6k2MQ4U8dt7eJcer1ViK88iewTYMNG+xAacEY71h8InoMQ7isvKt33RtZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915711;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=nDwOUqDlJ+NmVs6flYa6MuYmSfh0iz7puGJtjbG6+zI=;
	b=0Vf5T/ZmDBH1GMI4ZpkIbG0ivAFGKKnJrbxdag9SjqNMjL1ND92cxZBt/G7vKzfQGRzO
	 wdhN9X21z3QAW1NM14j4RWUXQGmDIILdRqX72dO+XaFgvYTUmvFKvDkwaXjng6bBGLP+N
	 R3lSpM3ITJO6DfM76Yb7qgIhpk+AHuL19iikPUY01KbyXjYXKQA6t8u/QslMpCjZ5NKD2
	 h8jDfpqRIyK74OAKik6/a+RL6CzSMOuyBNhjO3hBYlE2Y24nLlWR4T7LuMPD55jt1TrJg
	 /RIy9JWA+lFz3TxbBJp83HzdiP+s1uP0QZRtb0BNOHV0VQAmGSejFFonM9VhSzwVvpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TWLjZszE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B4E8606A329
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 15:15:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TWLjZszE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796915710;
	b=wuQbhTdCgqw19m22by3SK6h+levOHyUrJWAgWSPRt/Gi+X8xxmWPvHL/lC8h5khvAnf5
	 mSlCn/mJosID3nUR2J8DiftSpazZF08UpTo4cf78PW+iiXWTM/GiHysVRizA8pjsJKlHD
	 ne2jJ7dFBKRmwU96zwN222YKnWJm3daTiFv9miNt0iJeN5wujV5FPe9PiXwXDMWUdOygm
	 ngsQRRJEcSjZv6egxm7vjzwMGgXVL1/Y09U3mvMi4TswERMzYRJ+J02d1NGOAVmCJAoO5
	 W7qdekPq4LmheNgpgklvZjPpJVAw9hfLE9LsFDiN/aPCgoPCHJZDMGjgdPXCmXSu/kA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796915710;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=nDwOUqDlJ+NmVs6flYa6MuYmSfh0iz7puGJtjbG6+zI=;
	b=VW7NipM4SXs9gq6qwDYMBnQ/oCJxq8U10Q26xQFYzgTt/ZqPHX6857SU4xGwZao0ydww
	 SxXb4DjdOt2C45PrRfwx3/MnLLIwf5EPREiKqVAK/lTQ3KMu9ZtkjInpP0PHWlWjWe/85
	 bZUhP1qZ668ar5nwvtNe+pfZA6RFb7L5XoaQYCG6ozdkxvjM4IfEC4ZzawcRQpng8pMzC
	 zjyrdwqwU3cMnPvEQBx2DHrqw4Fv6fhuZgQKgvFu0PAS7ZW0s3QTCxtUOlYYmpSE1mwqy
	 lz/LViVLc2TZODgSS5HNw87YxnBiE+EF/yL7aOluIWHbpHI2Ia7AnO+g8S9kSnvf4OQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5B45A1F00A10;
	Thu, 10 Dec 2026 15:15:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796915710;
	bh=nDwOUqDlJ+NmVs6flYa6MuYmSfh0iz7puGJtjbG6+zI=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=TWLjZszESSSPwFld035UhKoklbJbR5DWvDzwl1smtwPKZMr2rgZI+zVLvT1ADaoBE
	 bdgtv4VZig97VrnvHGx3QYPwZIoZOwmPiKz8TOK8Msizjz2xGcR9HTREKdi98yvTpc
	 ztobJnD0ST+68I4NLuWT8Gx3VcTEj3ufIt74Ozq64zPP2SyTg4+of1CrdHifOZ36YG
	 84x3u8a8jQPGjQ+5LbIQZ6k0HNlMvb4Kl13o1bZNFJ89IyipS2HdaBAWw6sEBol0Nf
	 jgDUwBXadNqER65Tt4vmlg85NJxRJ/t9mUMm5P39ZcJlsAy6rRLVw2pk/EPPMTWbpC
	 DSAJ+64itfk9A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AF79E52129;
	Thu, 10 Dec 2026 15:15:09 +0000 (UTC)
From: Lorenzo Golluscio via B4 Relay <devnull+gollusciolorenzo.gmail.com@kernel.org>
Subject: [PATCH v3 0/2] clk: Skip parent enable when reparenting unprepared
 orphan clocks
Date: Thu, 10 Dec 2026 16:14:56 +0100
Message-Id: <20261210-clk-orphan-reparent-unprepared-v3-0-2dc7eb023221@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAPDBGmsC/42OQQ6CMBBFr0K6dgxtsYor72FclGGAKhTSAtEQ7
 m6BDTvdzcv/eX8m5skZ8uwaTczRaLxpbQB5iBhW2pYEJg/MRCwUF7ECrF/Qui5k4KjTjmwPg+2
 2OweZcZFLqZJzJlmQhKAw73Xg/tjYD9mTsF+sS6Myvm/dZ/1g5Evv77GRA4ciOyVEnLTA+FY22
 tRHbBu2jI1ir7v81AmIIU8VR56iQtR73TzPXx+tjB4tAQAA
X-Change-ID: 20261206-clk-orphan-reparent-unprepared-3b12d33647b3
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Brian Masney <masneyb@kernel.org>, linux-clk@vger.kernel.org, 
 Lorenzo Golluscio <gollusciolorenzo@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796915709; l=2207;
 i=gollusciolorenzo@gmail.com; s=default; h=from:subject:message-id;
 bh=aL5rLq5OjIxXDQQce9sxrLHzpMPQmjiOh7S0DIFQHnQ=;
 b=hNxgULGCaC2/l7u7K9uGXglAZfWuC3r/vT34Q2c6ctTU4Ir0qLZ1SXNpNP/o7g4rUQp4r3CBL
 mlFOOBMNeApCKbcXQIIWOtEJM9PRRfynYiPZqetyQTr+CY7bjnW5acX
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

To: Stephen Boyd <sboyd@kernel.org>
To: Brian Masney <bmasney+clk@redhat.com>
To: Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org

---
Lorenzo Golluscio (2):
      clk: Skip parent enable when reparenting unprepared orphan clocks
      clk: tests: Add orphan reparenting tests for CLK_OPS_PARENT_ENABLE

 drivers/clk/clk.c      |  24 +++--
 drivers/clk/clk_test.c | 240 +++++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 255 insertions(+), 9 deletions(-)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261206-clk-orphan-reparent-unprepared-3b12d33647b3

Best regards,
--  
Lorenzo Golluscio <gollusciolorenzo@gmail.com>


