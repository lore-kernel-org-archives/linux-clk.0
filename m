Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.61
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798587635;
	b=hdVFZ76f5sZEYk9kT15Oc7EzAkFc+4/fK6LJZICajBp99qMIZFquGFLC9CdwrAiP5ANZ
	 dkqSsKf8lmMoYcDoOwkRinBhaZzBpi4jIelV43Im7VEHBOwgoEppLPMvOC2NRcl+XvKpp
	 M+eZIJr8zjYH54J/efzkYSTBCjSpeJTQqZnrSDf+ysQPBTbQxnujtnJbpkqAWNxFJXy++
	 MCCCjxp/czvnWSsdS5C2jatA6ooPmV5pwOI2tUE7I/62Jii0GIPngwqvLxAUry8AoF+Ky
	 2usqTMfen+HfySocWdAGkGvs6xBiCu5ZY3NiSdtlzejeF98w5f4HKssjIj/+KP8MM7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798587635;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-Authenticated-Id;
	bh=H2nvxbfsbsq+HNr1cExEhY3cr/j6lPUKxrVv4TzecQ4=;
	b=CxtpTITzgYd/FRNRj3g74PHGiFw46WtMBXh6Qq2BmXOLPY5lTJNt0Wq28h3J8l5dTHo3
	 YaJnty4AuLq1Kiub2G89IIrXHRO9I6q5IpyBjrWC2zWvFV8pY1LWJFBWm/fNCdftECenS
	 MCZ+0iPDiPZCsaorzGDLYfRW42faYJfDdLDeLauntP9TWXHEp89ppYfMH2g1Sud97Y8Bl
	 gLowlpXQJedFotzfUQNulnPMDyndWg1cO2IZXWrdHSNIG9txI4XkwThJmZKNaCBQDcVJt
	 WJVhK5fblDOOofbnapU2nLS/3QF6t4ngYJ+izQ9cqusRR5bLdio0IkjRi/OoCDBAdmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bydra.dev;
	spf=pass smtp.mailfrom=bydra.dev;
	dkim=pass header.d=bydra.dev header.i=@bydra.dev header.a=rsa-sha256 header.s=x header.b=lGQyfspF;
	arc=none smtp.remote-ip=136.175.108.61
Received: from mail-108-mta61.mxroute.com (mail-108-mta61.mxroute.com [136.175.108.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 513C2606A682
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 23:40:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 513C2606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bydra.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bydra.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bydra.dev header.i=@bydra.dev header.a=rsa-sha256 header.s=x header.b=lGQyfspF
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta61.mxroute.com (ZoneMTA) with ESMTPSA id 1a2c42d287d000b42b.005
 for <linux-clk@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 29 Dec 2026 23:40:23 +0000
X-Zone-Loop: e6d962570df7502b0d1387bbb6e0bd7da26019629d81
Received: by filter007.mxroute.com (Postfix) id 4jzV7P4PhtzWZpZ;
	Tue, 29 Dec 2026 23:40:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=bydra.dev;
	s=x; h=Content-Transfer-Encoding:MIME-Version:Date:Subject:Cc:To:From:Sender:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References;
	bh=H2nvxbfsbsq+HNr1cExEhY3cr/j6lPUKxrVv4TzecQ4=; b=lGQyfspF+T98kZVooH/UM4DYAM
	JAxhVVAqQywuMMP6DVfG/i9Pi8Kv2JIA5MPcY4DBjuVIEYLWs1KS1mG5LZW8eSN62xEQdzKC7jMjO
	8tmNNK2ddm95DWlzQmRDJiymsvJiHaZYhZnxhEhNUi+Rzm0O4m/W9Iv/bRONImA6wlS48Y9Zh4gZD
	5S/H65a5pIBbABA8VL3MWeYSzag+A0hCPaeGe3bOopUj7C1WnCFj4jPson+MQUq6K5YBeWum6iJqY
	OoahdLHrszRVnbw3siI62GV3kPsEQWIYb0+Sob6az85Zih8fE7rB0Bq6Ko4hC0WiYqKmYskdV58aj
	2HF3L2tw==;
Received: from submission.mxroute.com
	by sunfire.mxrouting.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <oss@bydra.dev>)
	id 1xignf-0000000GRRR-42v1;
	Wed, 30 Dec 2026 00:40:16 +0100
From: Dra <oss@bydra.dev>
To: sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com
Cc: linux@roeck-us.net,
	linux-clk@vger.kernel.org
Subject: [PATCH 0/2] clk: Unprepare critical clks that fail to enable
Date: Wed, 30 Dec 2026 10:40:03 +1100
Message-ID: <20261229234005.41505-1-oss@bydra.dev>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authenticated-Id: oss@bydra.dev

If a critical clk prepares but then fails to enable while it is being
registered, the framework can't undo the prepare, because its own
protection of critical clks blocks that. Patch 1 fixes this and patch 2
adds KUnit tests.

The resulting warning shows up in public boot logs. The first is from a
vendor kernel, the second from a test kernel with a local patch that made
the clk critical:

  https://github.com/spacemit-com/K3-Ubuntu-Images/issues/6
  https://github.com/ooaklee/linux_ms_dev_kit-sp11/pull/99

These logs don't show the leaked references. Those were only reproduced
with KUnit, not on hardware.

Alternatives to clearing the flag in the error path:

 - Setting CLK_IS_CRITICAL only after the clk is enabled is as short, but
   it changes the successful path too, and hides the flag from the
   prepare and enable callbacks of the provider.
 - Splitting clk_core_unprepare() into a checked and an unchecked variant
   avoids changing the flags, but it moves more code for one caller.

I can switch to either one if you prefer.

All five new tests fail without patch 1 and pass with it. The other clk
KUnit suites give the same results before and after. All were run under
QEMU, on arm64 with PROVE_LOCKING and with KASAN, and on 32-bit arm
without CONFIG_PM, where the runtime PM test is skipped. To run the new
tests:

  ./tools/testing/kunit/kunit.py run --arch=arm64 --make_options LLVM=1 \
      --kunitconfig=drivers/clk clk_critical_enable_fails

AI tools were used: OpenAI Codex found the bug during a driver review.
Claude Code (Claude Opus 5.6) traced the history, wrote the patches, the
changelogs and this letter, and ran the tests. The prompts asked it to
establish whether the bug is real, to compare minimal fixes, and to write
a focused regression test that runs on the real framework.

Dra (2):
  clk: Unprepare critical clks that fail to enable
  clk: tests: Add tests for critical clks that fail to enable

 drivers/clk/clk.c      |   7 ++
 drivers/clk/clk_test.c | 183 +++++++++++++++++++++++++++++++++++++++++
 2 files changed, 190 insertions(+)


base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2
