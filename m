Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678445;
	b=2BO0QcoyxNDJblXt+JhxSX2/hUUJOLYSeCSTwtg9KsaMmxjXNbAg2Jxz3LTKAnUalGV4
	 ktzUsiEu72CNLWGKPs6KL9suneXpla7D94/KhRhP3MUQyaelFOW5OgfW29+HrzBLy3IhH
	 ca1scmIw+zogkHZXWCJ9w93vYzzghMz834Wi8OXDVyu7K3k1ksp+nWX+hxjLsd/5GLvZ/
	 ses+Pl0t7wKj+eiJY0xLutkFxDX/8TC1tefAo0tNic5zC4c91FdOF9c8K+MzrQzL+ELeH
	 GohYhAvtdzAqOwLUey5zJVOycVcgoV7BQQXgUT+ypUm3+PBXQzgX7rAOyiD29RMQYKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=R1eCS/SCwz7uW36u3ixD75BBDfFcaHy4Xrm/r7UWzcA=;
	b=FSqaib9XZC5Tk23VpmmwhCpD6ZDLW157+Hw5ZT98X8MfShrn/TIesFceVTtHt5eRPR8K
	 qTzGT1fr9i0ztzUvpLa2ryC66FItNEWaIxInkBgYcghRxshw0LAQ/ecjvTmxwhchM1HP/
	 ZiFHlhnrlRU147OIKYt0QjAljHd27h2rgBYiHrIqPGMVlD40Dqo3fZlVRpr8zNzfsxXwq
	 RdyupQr0aElEmwZGv9tGp6DK48YibSLKnZeoN2l4J5OfeJ2gCOCVH4pF4w7nUknGDtR0V
	 VPFZ2wioxqtUlUMmq7j6pPQtptdqXoyD1SiYC2ndlcc+nJkO4qElHHfCVjZaSgvODqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KdBObVdn;
	arc=none smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07DAA606A684
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 00:54:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07DAA606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KdBObVdn
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-59909719be3so182680b6e.2
        for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 16:54:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678444; x=1799283244; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=R1eCS/SCwz7uW36u3ixD75BBDfFcaHy4Xrm/r7UWzcA=;
        b=KdBObVdn3b0StLQY4GwbW1L/1ePn3DPhfeevHUobDnwodxI32B7XzMZ+rQ+VzjTwEo
         /zTvhK90RdsPaEnytArUfhIO3gdAzUo/U9VoVJtKYjs+e3vT8dAJ2BJ005wSG01mqeSf
         byiI+DZe+3MjNwAAInuKRqEN4uzcCpoTqSq7TmpmMkhv62toBv1vGBjTog1O0E4xmjTj
         1+JjwguY7Mgfq11Mg5Z1MvTXkTmANBLjdh9S6/7PiITTIpdmCwwCKvfRDA7neFowLIZ6
         xQz6uqmyn2k5gXTk7r3km6Cgm1YQmG3K9oOUyq0KcSgQQa401Ka2GpV9NAKcbRylgYj9
         lxvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678444; x=1799283244;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=R1eCS/SCwz7uW36u3ixD75BBDfFcaHy4Xrm/r7UWzcA=;
        b=0+nsuVvXj4nmpPp9MGLmrH01SkABw14WfNa5CepGYpWCBsd96V6xuw0h7d98YQJ8+R
         zU5AhVIXc4SA91TwQ+GGTJPktWQfJPUoIKOozPqB5A1Gm1Qw4WAcYQgGnBlSrDv3qqF3
         ol0AXVQe/5DsxVbNXJA5Z5ocBwF0dbregxM12T8/DSK02RJ+Cjf1OQhWXJr07eX+U9YJ
         JaU5pVjsBKBxXFktsV2fPQgPI1W5zbQm15yWSxScDI3BRsXolGtt1FeUkqmLlPtK8MHg
         k47T3T7hacDl7f1aTNB9M2QZOejLn/VNpwLC4UJSXWXC2Kq3KgCVbfTBJnXfwjdZCvdd
         KyqA==
X-Gm-Message-State: AB4q+uEHFEMI00/5/iy3PniqMyFFbZkRkmF8SSlqqvqCPAlMEEKAi7vp
	m3a5HO6BwPqWePIZlP4hTdu8KZiv8sr6tAqxBQ/twSJcWIFV2X5tvf4s
X-Gm-Gg: AZFdTZf0mlejRLAgGdmA2Xey99txq8I6ZFgL1U1lP6EgbRPlu90Mt+285TEB+euUI27
	L6xhg4X3ch9UkN6FP7KeCVLetOakIKpDvHzlxDmifzHIUoXt13Cyye6pGmwbLwBc5m6ZeFZUaO2
	lQ6+8rp161JlkhSnmGCUJHA7vfWEf6VBC5q63oWCz26TLVK9eODaw4m3iSTuEnwwlT+2PuHFEDh
	u/Ouu5Zv/9p+VtC43WdnU3urB+DWUPMLdCd0wXcmF1WEZbS4/iXU3vq0eQpJHPMGKcdO5KILTfK
	jrLdsDWoSkedora/6svAKy9cohBDYimzefswsLxvjzqFN4RxwMfYTPgHDvZMwTZye6HFEjd72wH
	r17jLq0mVAu8eAaxaaDb9FKRdyKzHD4ZjS+ftkaAjIKtNDEYkM7PvkqpRQ3p0mR1x1XocJxiDMQ
	Jx43iiY5wZ0CRVPU71tzDui5ucGMfABg4Y1riguyBZa+KMt51ej1Nxk3td/RWT2kDbkCffoTLiE
	MunDvpqHZMzeJ+7BTNrQwZLJSDUMpz8wOV/XkjNwqyGA/MMdWrpfZNJb4fS7qEUbJNJbdkdTER+
	ppCUEubDWNKow4GS5mNet5K2ZR7nUmrPoanDk/rZVSWMwp6e7nnIY2/eC2ahwHRK6AHj4I3R8HQ
	iRCRbHg0CmRViGw0cxaYfsEwJFanRHjw5smtVYV/g2W029IDfgs6MWMjtwLqj06Mhf2Dei6VvJf
	dO2YzJ92ud15kj+15mWtxnKVYW2J/EPp6jBMLF1rGBZmY3F/FNrL6YKgX4B+4MDZ5dCbUIxlnNH
	04=
X-Received: by 2002:a05:6808:15a3:b0:582:4f94:d9ce with SMTP id 5614622812f47-589a452c587mr14690659b6e.35.1798678443736;
        Wed, 30 Dec 2026 16:54:03 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:03 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v7 00/25] clk: send abort notifications when a parent
 change is vetoed
Date: Wed, 30 Dec 2026 17:53:27 -0700
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43OTW6EMAwF4KuMsm7a2CH8zKr3qLpIjBnSDjAKF
 E014u5N6KKIBaqUzYvtT+8hRg6eR3E+PUTg2Y9+6GMonk6CWttfWPo6ZoEKc1AIcvxynZ8kXT/
 lzQbuJ2ndECY5g3QVarRU6roGEYFb4MbfV/zt/TfH6w+mKYlpw9mRpQu2pzZ9RfQlwT3fpzRu/
 TgN4XstN0Ni/tUjPpBY6RxKKBEber101l+faehE6jHjH4WgDimUSpoGuVQ5ZFUGe0pvKX1I6Uh
 R7F5WUFhS9Z7KtpQ5pLJINY4bXdSxmeI9ZbZUdUiZSBWgM1IONGdmT+UbCstDKl8pIAtkDDV2S
 y3L8gPe4GLtbAIAAA==
X-Change-ID: 20261021-submit-clk-parent-abort-v1-b9232ac83dd1
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Prashant Gaikwad <pgaikwad@nvidia.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Ulf Hansson <ulfh@kernel.org>, 
 Dmitry Osipenko <digetx@gmail.com>, linux-tegra@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>, Russell King <linux@armlinux.org.uk>, 
 Thomas Gleixner <tglx@kernel.org>, 
 Patrice Chotard <patrice.chotard@foss.st.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Andrea Merello <andrea.merello@gmail.com>, 
 linux-arm-kernel@lists.infradead.org, Michal Simek <michal.simek@amd.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, linux-serial@vger.kernel.org, 
 Sebastian Reichel <sre@kernel.org>, Pavel Machek <pavel@ucw.cz>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Chen-Yu Tsai <wenst@chromium.org>, linux-mediatek@lists.infradead.org, 
 Andi Shyti <andi.shyti@kernel.org>, Wolfram Sang <wsa@kernel.org>, 
 Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>, 
 linux-i2c@vger.kernel.org, 
 Manikanta Guntupalli <manikanta.guntupalli@amd.com>, 
 Heiko Stuebner <heiko@sntech.de>, Doug Anderson <dianders@chromium.org>, 
 Max Schwarz <max.schwarz@online.de>, linux-rockchip@lists.infradead.org, 
 Paul Cercueil <paul@crapouillou.net>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 linux-mips@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 Arnd Bergmann <arnd@arndb.de>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Marek Szyprowski <m.szyprowski@samsung.com>
X-Mailer: b4 0.17-dev

When a driver vetoes clk_set_parent(), the mux keeps its old parent,
but drivers that prepared for the switch never get an abort. A timer
can keep a divider chosen for a rate increase that did not happen.
On a veto, clk_set_parent() now notifies those drivers and returns
-EBUSY without asking the provider to switch parents. A provider
failure also sends ABORT so callbacks can restore temporary dividers.
The core then refreshes the rate cache while preserving the rates
consumers requested.

The clock core still stops PRE at the first veto. It sends ABORT only
to the clocks PRE reached, using the same old and proposed rates. On
the vetoing clock, ABORT restarts at the head of the notifier chain,
so a callback can receive ABORT without having received PRE. Only
PRE can be vetoed. A new SRCU helper lets POST and ABORT reach the
rest of the chain even if one callback returns an error.

A notifier can also trigger a nested change with the same rates. A new
helper lets drivers match a completion to the PRE that changed their
hardware. Cadence and Rockchip I2C can then avoid rewriting registers
if they never changed the dividers. OMAP SSI resumes only the ports it
quiesced and keeps the TX divisors for the unchanged rate. Tegra20
EMC restores timings only if it programmed its shadow registers.
Ingenic DRM unlocks its pixel clock mutex only for the change that
acquired it.

For clk_set_rate(), send ABORT when both the input and output rates
stay unchanged. If a divider compensates for a new input rate, send
POST so the divider stays in place. Other consumers can then adjust
their prescalers, I2C dividers and power-domain votes to the actual
rate rather than the proposed one.

If a provider cannot resume to calculate a rate needed by a notifier,
fail the request instead of assuming the clock passes its input through.
Keep idle, unmonitored subtrees from blocking shared clock changes.
Preserve an enclosing rate plan across failed nested requests and detach
children before releasing a removed parent. Hold runtime-PM references
on paths to prepared notifiers before changing rates, so a failed resume
cannot leave them restoring state under a partially changed clock tree.
Keep notifier chains on each clock so dispatch visits only the handles
monitoring that clock.

Given the dependencies on the new clock notifier helpers, I suggest
taking the series through the clk tree with acks from the respective
subsystem maintainers.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v7:
- Serialize Cadence controller resets with notifier divider updates,
  including shutdown. Use a per-attempt absolute zero-slack monotonic
  clock-admission deadline (falling back to CDNS_I2C_TIMEOUT when
  adap->timeout is zero or negative) instead of a shared bus-lock
  budget, so parent-locked mux deselection and unlocked __i2c_transfer()
  callers are never blocked by an exhausted payload or I2C_TIMEOUT == 0,
  without changing other adapters' dynamic timeout handling.
- Validate proposed Cadence input rates before reserving or draining
  transfers, then drain active message batches for a bounded interval
  instead of immediately vetoing shared clock changes. Capture active
  state and the 10 ms zero-slack absolute deadline under the controller
  lock at reservation, accept initially idle controllers immediately,
  and share that transition deadline across Cadence controllers notified
  under the same clock transition (and any nested transition it
  triggers). Retain the deadline across delayed arming and spurious
  wakeups and reject completion observed at or beyond it. Exclude PM and
  bus recovery from the drain, serialize the pending clock-change check
  with switching an idle registered slave to master mode under the
  controller lock, restore slave mode across clock waits, step
  bus-polling sleeps down below the remaining admission deadline so
  early bus release is observed without oversleeping and skip recovery
  once capped or expired, and enforce an expired wait after wakes,
  before and after bus polling and recovery, on slave-busy exits, and at
  both locked admission points.
- Combine atomic transfer completion with clock bookkeeping to avoid a
  redundant controller-lock section while preserving the RT lock order.
- Replace runtime-PM membership scans with per-core ownership markers
  and preserve enclosing markers across nested direct rate requests.
  Skip held references before allocating vector space, and do not write
  ownership markers on clocks without runtime PM. Sample the live parent
  rate after provider execution when deciding POST completion.
- Leave topology unchanged after a failed parent preparation or enable;
  when old and proposed parents share a changing ancestor, power the
  surviving old-parent path up front and refresh surviving subtrees
  (including chained planned migrations in either traversal order)
  against their live parent without applying rates planned for the
  failed parent, while keeping ABORT for clocks on unchanged parents.
  Suppress repeated automatic orphan adoption after failure, with
  explicit retry or parent replacement allowing recovery. Let prepared
  rate-gated and parent-gated clocks repair adoption of their
  hardware-selected source without switching hardware or bypassing rate
  prediction, notifications, or protection for other parents. Track the
  failed source across alternate-input eviction and failed provisional
  switches.
- Release KUnit test references only after their acquisitions succeeded.
- Annotate the notifier guards and parent-notification walk with their
  prepare-lock requirement.
- Serialize Cadence atomic role checks with transfer admission and mark
  the pending-state writes paired with lockless waiters.
- Embed each clock's reusable rate proposal inline in struct clk_core
  on 32-bit builds and when CONFIG_DEBUG_FS is enabled, allocating it
  separately only on 64-bit builds without debugfs so struct clk_core
  stays in its existing allocation class in every configuration.
  Allocate temporary records only when a nested request overlaps an
  enclosing plan.
- Visit each planned child once in PRE and application, even when
  callbacks move it into or out of the live child list. Read the next
  live link after callbacks. Reject unplanned PRE attachments and
  cross-branch moves within the active plan, including insertion behind
  the walk's cursor and attachment during runtime resume, before
  applying the plan. Avoid an unchanged duplicate POST after a nested
  POST attachment.
- Stop the rate-change PRE walk at the first veto, then abort only
  preparations already reached. Later siblings must not add drain waits
  to a failed request.
- Inject KUnit PM failures only in the test task, independently of
  global debugfs PM walks, and count its gets and puts. Activate stubs
  before taking manual resources; use a distinct final rate for newly
  attached subtrees. Keep removable parent lookup by name and cover
  recovery of explicit and rate-driven parent changes independently.
- Drain the live child list during unregister and retain children moved
  to a surviving parent. Propagate protected orphans' votes on adoption
  and replacement.
- Fix the PM-disabled KUnit build and unregister-test lifetime. Record
  atomic callback violations for checking in the test thread; keep the
  detach test's incoming parent unresolved so unrelated registrations
  cannot readopt it; cover orphan protection, shared-ancestor and
  chained failed migrations, cross-branch moves, surviving old-parent PM
  failures, and callback-driven changes to the child list.
- Link to v6: https://patch.msgid.link/20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com

Changes in v6:
- Handle standalone POST notifications in the ARM global timer and
  Cadence TTC while preserving enclosing preparations across nested POST.
- Reserve Cadence I2C transfers before resume and restore the controller
  only on its first clock enable. Defer divider writes during a master
  transfer when a forced reparent reports POST without PRE.
- Let sleepable Cadence I2C transfers wait for pending clock completion,
  bounded by the adapter timeout. Keep atomic rejection free of clock
  enables and register writes, and wake waiters on every completion path.
- Reject atomic Cadence transfers in slave mode before touching hardware;
  retain the sleepable master's mode switch and slave-role restoration.
- Propagate rate-prediction PM errors only to affected notifier paths,
  allowing shared clock changes through idle, unmonitored subtrees.
- Keep speculative rate and parent/child proposals in request-owned records
  and restore the enclosing request on exit. Grow larger plans in fixed-size
  blocks. Stop child calculation when recursive parent planning fails.
- Orphan children even when their normal detach fails. Release inherited
  enable, prepare and protection votes before terminating the parent, with
  topology and enable changes under the enable lock.
- Link to v5: https://patch.msgid.link/20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com

Changes in v5:
- Send POST when a divider compensates for a changed parent rate and
  check the rate seen by a second consumer in the clock KUnit tests.
- Use the resulting rate on POST for the ARM global timer, Cadence TTC,
  Tegra power domain and Rockchip I2C controller.
- Hold runtime-PM providers on notified rate-change paths before changing
  parent rates; return a resume error and release earlier references.
- Propagate resume errors when calculating proposed rates for both
  rate and parent changes. Cover both failures and retries in KUnit.
- Keep reporting Tegra30 EMC completion errors without stopping POST.
- Preserve the proposed rates in ABORT after a provider parent-switch
  failure, and recalculate cached rates after callbacks restore dividers.
- Preserve requested rates across a failed parent switch so lifting
  a temporary rate limit restores the consumer's request.
- Cover failed provider switches, retry and rate limits in the clock
  notifier KUnit tests. Split the parent-change tests from the rate
  change and runtime-PM tests.
- Release the Mediatek mux notifier guard if selecting bypass fails.
- Reject Cadence I2C input rates that would exceed the requested SCL
  frequency even with both dividers at their maximum.
- Split out the Cadence I2C clock enable leak on unsupported atomic
  transfers.
- Keep Cadence I2C clock references balanced after failed resume and
  validate rate changes while the controller clock is gated.
- Keep the Cadence I2C input rate stable while probe caches the
  initial dividers. Fail probe if the common clock framework cannot
  register the notifier for subsequent rate changes.
- Defer blocking new Cadence I2C transfers until the clock core pairs
  PRE with POST or ABORT for both parent and rate changes.
- Document the SRCU context of completion notifications.
- Link to v4: https://patch.msgid.link/20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com

Changes in v4:
- Serialize Cadence I2C divider updates with clock gating and resume.
  Reject nested changes while a prepared increase is outstanding, even
  if the controller has suspended. Use the resulting rate on POST.
- Pair the Ingenic DRM pixel clock mutex with the change that took it.
- Allocate the first change record alongside the notifier chain under
  the prepare lock.
- Rebase on clk-next.
- Link to v3: https://patch.msgid.link/20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com

Changes in v3:
- Keep clk_set_parent()'s existing stop at the first veto. Record the
  clocks reached by PRE and replay their saved rate pairs on ABORT,
  including across nested parent changes.
- Match driver cleanup to the change that prepared the hardware. Let
  peer callbacks unwind if a Tegra power-domain update fails.
- Keep the Tegra30 EMC usable when either timing check rejects a rate.
  Restore Cadence and Rockchip I2C dividers only after a prepared
  clock increase.
- Pair Tegra20 EMC timing updates with successful preparations.
- Let POST and ABORT reach all subscribers despite callback errors.
- Abort outstanding preparations if clk_set_rate() skips POST. Keep
  notifier chains on the clock they monitor.
- Clarify how a veto affects later notifiers on the same clock and which
  rates are reported on success.
- Use KUnit-managed lifetimes throughout the mux notifier fixture and
  cover child POST suppression, a temporary divider, nested changes,
  multiple handles, completion errors and a retry after an unchanged
  rate.
- Rebase on clk-next.
- Link to v2: https://patch.msgid.link/20261210-submit-clk-parent-abort-v1-v2-0-5f2e80614941@gmail.com

Changes in v2:
- Notify the whole subtree with PRE_RATE_CHANGE before checking for a
  veto, then send ABORT_RATE_CHANGE to the same subtree with the same
  rates, as clk_set_rate() does. v1 sent ABORT_RATE_CHANGE through
  __clk_recalc_rates(), which also reached notifiers that never saw
  PRE_RATE_CHANGE, reported the current rate as both the old and new
  rate, and overwrote req_rate (Brian)
- Move the tests to their own patch, use clk_hw_get_clk_kunit() and
  check the rates in the notifications (Brian)
- Add a test for a notifier on a child of the mux
- Drop Konrad's Acked-by since the fix has changed
- Rebase on clk-next
- Link to v1: https://patch.msgid.link/20261021-submit-clk-parent-abort-v1-v1-1-2936181822fc@gmail.com

---
James Hilliard (25):
      clk: tegra: do not stop clock change completion notifications
      memory: tegra: Leave the Tegra30 EMC state unchanged on clock abort
      clk: let notifiers match completion to their preparation
      soc/tegra: pmc: unlock only for a prepared PCLK change
      clocksource/drivers/arm_global_timer: Restore only a prepared prescaler
      clocksource/drivers/cadence-ttc: Pair prescaler writes with their clock change
      serial: xilinx_uartps: Do not reset FIFOs after an unprepared clock change
      clk: tegra: Restore the power domain only after a prepared increase
      HSI: omap-ssi: Resume only ports quiesced for a clock change
      clk: mediatek: Restore the bypassed mux parent only for its clock change
      i2c: cadence: Reject input clocks beyond the maximum SCL divisor
      i2c: cadence: Check atomic transfer support before enabling the clock
      i2c: cadence: Restore dividers only for a prepared clock increase
      memory: tegra: Restore Tegra20 EMC timings only after preparation
      i2c: rk3x: Restore dividers only for a prepared clock increase
      drm/ingenic: Unlock the pixel clock mutex only after preparation
      notifier: Add an SRCU call for events that cannot be vetoed
      clk: Deliver completion notifications even after a callback error
      clk: send abort notifications when a parent change is vetoed
      clk: Finish pending notifications when a rate change skips POST
      clk: Propagate runtime PM errors when predicting clock rates
      i2c: cadence: Keep master transfers out of pending clock changes
      clk: Keep notifier chains on the clock they monitor
      clk: tests: Check notifier rollback on parent changes
      clk: tests: Check rate change completion and runtime PM errors

 drivers/clk/clk.c                         | 1230 ++++++++++---
 drivers/clk/clk.h                         |    6 +
 drivers/clk/clk_test.c                    | 2809 ++++++++++++++++++++++++++++-
 drivers/clk/mediatek/clk-mux.c            |   25 +-
 drivers/clk/mediatek/clk-mux.h            |    2 +
 drivers/clk/tegra/clk-device.c            |   36 +-
 drivers/clocksource/arm_global_timer.c    |   93 +-
 drivers/clocksource/timer-cadence-ttc.c   |  144 +-
 drivers/gpu/drm/ingenic/ingenic-drm-drv.c |   12 +-
 drivers/hsi/controllers/omap_ssi.h        |    3 +
 drivers/hsi/controllers/omap_ssi_core.c   |   32 +-
 drivers/i2c/busses/i2c-cadence.c          |  626 +++++--
 drivers/i2c/busses/i2c-rk3x.c             |   26 +-
 drivers/i2c/i2c-dev.c                     |    2 +-
 drivers/memory/tegra/tegra20-emc.c        |   21 +-
 drivers/memory/tegra/tegra30-emc.c        |   36 +-
 drivers/soc/tegra/pmc.c                   |   14 +-
 drivers/tty/serial/xilinx_uartps.c        |   16 +
 include/linux/clk.h                       |   83 +-
 include/linux/notifier.h                  |    2 +
 kernel/notifier.c                         |   40 +-
 21 files changed, 4660 insertions(+), 598 deletions(-)
---
base-commit: b8fd42bc9aa0277d658e13ec485df7eabf04772e
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/clk/linux.git clk-next
change-id: 20261021-submit-clk-parent-abort-v1-b9232ac83dd1

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

