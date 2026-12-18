Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797636394;
	b=RTTtO2pABrcsD4UvZE8ZuZXMlMfMq25BIyfXvThDfaQdlROP3uDrJCtBEBQeKjzWSUcA
	 QMm31jJD+9h4V99I5V4BFI5SIK2QQy68ZjW78+9Q4RFydf8HAWybZZepzjKJdSavZBwg0
	 vZQijjYVm/H5c73tWJ7Pjsl310go96JNsJSF/ueZ/IZNUU1Wamqv+gKR8AG9pfNCisjRZ
	 LlHGAGTSIJV+VplxZ/dD+2UqxW9yFGquXFU/ePuPoGCkHHmIalt1ffU4KYR48Q+H9l2zd
	 BtkypgS+qzf9gcMX6F1cFLYal36y1dhEKJ6rieF1SHXTPKX7hMEA9pIw9pPoHftOJPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797636394;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qhnuhbQjzhd/OnrHuCfaG/23bepTVMZX6D3soUG8+tA=;
	b=RqmOWaJzNu6hbTB+aFTS1sTDLAVaWD8Dn+vi4R6+90y3LR9AxO22vBCU9qWUCwC2bHoq
	 5tEyPvtaLSf4i415IpeyWLbtxRLLpeZ+kJvxJIhm5HJ8ac7ug2Rq1xwXTUZUvepJtAQSR
	 nlwOEbj+xwws6AQj8C+FtPJMTrs1q0lmzJc6BLLaF5zXr4pHhdv0/kKZETfb9GoWvBS3A
	 spRkA+lv8uDF+dWuGJqEkBXGGQEdchLllDcKXP5Ci89KbYU5eJWzGZ7tg6tLJUuzX//zw
	 Cz0yIDz4K+kx0zAONrNazKpIV7l8s+3Zw3rUxUhLH6p0Y8pnKJcEE/oZIg9WOYcqt6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KPxLxbE3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53E36606A333;
	Fri, 18 Dec 2026 23:26:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KPxLxbE3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 815F51F000D9;
	Fri, 18 Dec 2026 23:26:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797636393;
	bh=qhnuhbQjzhd/OnrHuCfaG/23bepTVMZX6D3soUG8+tA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KPxLxbE3xenpipZOiHO+WVhuegOcWKFkrG0qF5kWLjRwGuVtw4XABKzgvgIcu8dsg
	 FXngQT0ZLT+5GnWJGGR7q9psQubdQvavYNFvGn1V8qh61jETUc4a+5ZMIDVsv/PPGe
	 UQXZslj8Hc89APHeh4+5IW1keRmNg8cGYZ84EGIt1Cf2mOn4s3AYc38DeKPdt08Ye7
	 oQyzBdlktBYLHxlO/cfe30DE3LBfQgYWzV4PardK/7HGdoQjv8rFG7NKm/gZr1lmzK
	 B1ra0HSMLuSVbK7eLx6iyN9vZLA1hh7Clu3lrqnE0BzwF7sIaCIH53hcXZjAdhOmpE
	 4ParE+3f9V1Vg==
Message-ID: <sashiko-outbox-278776@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 29/70] pmdomain: qcom: cpr-common: add the CPR3
 software closed loop
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-29-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-29-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 23:26:33 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] pmdomain: qcom: inverted BUSY poll condition in
  cpr3_loop_request()
- [Low] pmdomain: qcom: unconditional quot cache update in
  cpr3_loop_set_targets()
- [Low] pmdomain: qcom: cpr3_loop_* APIs omit locking and sleep-context
  docs
--

commit 128a7fe079ac8badf82f7181c83ce21695905846
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

pmdomain: qcom: cpr-common: add the CPR3 software closed loop

This commit adds shared CPR3 software closed-loop helpers to cpr-common for
controller initialization, target programming, interrupt arming, and
request/ack handshakes.

> diff --git a/drivers/pmdomain/qcom/cpr-common.c b/drivers/pmdomain/qcom/c=
pr-common.c
> index 7bb5457683dca..7a44cd6ee00ae 100644
> --- a/drivers/pmdomain/qcom/cpr-common.c
> +++ b/drivers/pmdomain/qcom/cpr-common.c

[ ... ]

> +void cpr3_loop_set_targets(struct cpr3_loop *loop, unsigned int thread,
> +			   u32 ro_mask, const u32 *quot)
> +{
> +	unsigned int i;
> +
> +	for (i =3D 0; i < CPR3_RO_COUNT; i++) {
> +		if (!(ro_mask & BIT(i)) && quot[i] !=3D loop->quot[thread][i])
> +			cpr3_write(loop, CPR3_REG_TARGET_QUOT(thread, i),
> +				   quot[i]);
> +		loop->quot[thread][i] =3D quot[i];
> +	}

[Severity: Low]
Should loop->quot[thread][i] only be updated inside the if block?  When
ro_mask & BIT(i) is set, the register write is skipped, so overwriting the
cache desynchronizes it from CPR3_REG_TARGET_QUOT(thread, i) and can skip
programming the hardware when that RO is later unmasked with the same value.

[ ... ]

> +	status =3D cpr3_read(loop, CPR3_REG_IRQ_STATUS);
> +	if (!(status & (CPR3_IRQ_UP | CPR3_IRQ_DOWN))) {
> +		cpr3_loop_enable(loop, false);
> +		readl_poll_timeout(loop->base + CPR3_REG_CPR_STATUS, status,
> +				   status & CPR3_CPR_STATUS_BUSY, 10,
> +				   CPR3_LOOP_TOGGLE_TIMEOUT_US);
> +		cpr3_write(loop, CPR3_REG_IRQ_CLEAR,
> +			   CPR3_IRQ_UP | CPR3_IRQ_DOWN);
> +		readl_poll_timeout(loop->base + CPR3_REG_IRQ_STATUS, status,
> +				   !(status & (CPR3_IRQ_UP | CPR3_IRQ_DOWN)),
> +				   10, CPR3_LOOP_TOGGLE_TIMEOUT_US);
> +		cpr3_loop_enable(loop, true);
> +		return CPR3_LOOP_NONE;
> +	}

[Severity: Medium]
Is the poll condition on CPR3_REG_CPR_STATUS inverted?  readl_poll_timeout()
exits when its condition becomes true, so status & CPR3_CPR_STATUS_BUSY
returns immediately while the controller is still busy instead of waiting
for it to go idle, and stalls for the full 200 us timeout when already idle.

[ ... ]

> diff --git a/drivers/pmdomain/qcom/cpr-common.h b/drivers/pmdomain/qcom/c=
pr-common.h
> index 575d4409e89ec..1e410803bcadf 100644
> --- a/drivers/pmdomain/qcom/cpr-common.h
> +++ b/drivers/pmdomain/qcom/cpr-common.h

[ ... ]

> +struct cpr3_loop {
> +	void __iomem *base;
> +	const struct cpr3_loop_desc *desc;
> +	bool on;
> +	u32 irq_en;
> +	u32 ro_mask[CPR3_LOOP_MAX_THREADS];
> +	u32 quot[CPR3_LOOP_MAX_THREADS][CPR3_RO_COUNT];
> +};

[Severity: Low]
Should struct cpr3_loop and the exported cpr3_loop_*() helpers document
their locking and calling-context expectations?

struct cpr3_loop has no internal lock, so callers must serialize all
cpr3_loop_*() operations externally.  In addition, cpr3_loop_request()
describes interrupt handling in its kernel-doc but calls sleeping
readl_poll_timeout(), so it requires a sleepable context and lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D29
