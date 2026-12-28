Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798476877;
	b=bC8KOcurcr+rfxM2kbgdaCtrpdOD0LshCOC/SX/OneChcnkkxfvVnRv7lybDIo5lz4fk
	 fvGmYzGhoMFeZHw045ctfN8xQZcZFQtSUm9sF3NNi5nLAHif2P8TcQUfPy5nqdHIrWUKY
	 E7HEHmJUAZbLsoMboUS7Ps7t6SbmmkDFf6v8Ffv3TOeMCYA7buDfYAcCehLAYQ0OMx/HN
	 aBBtlfGgBafzW7r9LHqTv/otr1pw/vW3ykP0YnxO/Zcn+IUs0PnDHv3MJ/dwoYdJo04rw
	 KfJgKGD2S7wKY/gWBXSMzd74yVXNZZTXEjlyJAr18UUVMTJ9CPqrh9H9TzuMIWdQq0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798476877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version:X-Mailer:Content-Type:
	 X-Developer-Signature:X-Developer-Key;
	bh=s5LzedDv4yarR+Q2fCUeWbFir+Rh2Q6aAxmDllgtzYo=;
	b=xzvTEVp74uebxJPApafnotHG8rrIEg6U0zmtypSNt/dLLUMPxiFPFMfoMAzXy2oHvnN4
	 /uNoZdecN82iv0Gt3qHWrF+pjLk+gGdlbUpt+MRcEM/DoE6xlF3EDafvycdDN2zYjn0ZQ
	 GTN9CzNXem04DWOd0DAh/Sjbw7bkcPFKqH8jc77zs5Uz1iUxlgiTYRGpnOgdu65wajaaG
	 yghRTuG1b/kCZ0GOY0MAi+zaZqFTVSZLFUFKpBcTJWzu+m225N/ixplbhqYW30TwHpsHO
	 3+xuDqzgMjZ1D7vid9bskZgmANi5rcUHyOhuwY66JLx8Ti3yOSdOy172gn/5gTTlh/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WyjTobjW;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19BAB606A31F
	for <linux-clk@vger.kernel.org>; Mon, 28 Dec 2026 16:54:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19BAB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WyjTobjW
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-9545d18b1bdso601661585a.0
        for <linux-clk@vger.kernel.org>; Mon, 28 Dec 2026 08:54:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798476876; x=1799081676; darn=vger.kernel.org;
        h=content-type:mime-version:content-transfer-encoding:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s5LzedDv4yarR+Q2fCUeWbFir+Rh2Q6aAxmDllgtzYo=;
        b=WyjTobjWGWySgbanwxUD/KClI7YMBhmSMOSds2KLxJ4jzchiGldbPWdN3IX73ICtau
         lvc26BJb8WwAIGrDbz1HicTuZNgtmtWHOZqwP0c7bZsTD3dOndh99MlhvnUulZgJ5/9I
         AZlgXSDU02WCT6BwA5wqQMdl+4sb6YvZ0IM6DOIhIBStMG8aAKadaRkg7JmgNqr0S9Nl
         6CgtHYZAcH/Uv2LI1twulQgEJPxiCEg9VwNau3YToHqsE+fr31YFRKZjTqJ+sAuXPp7l
         tdOT1hlItwWqnVS65CCvVJE8VDUAHQPm58IF5rbeU7u5VeoG8VrjdkL6tNfx6NKHdquL
         FSWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798476876; x=1799081676;
        h=content-type:mime-version:content-transfer-encoding:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s5LzedDv4yarR+Q2fCUeWbFir+Rh2Q6aAxmDllgtzYo=;
        b=vYthBvdJANPeydAufdzkTBTxcboLszLzdgFAzZMQb2kPS1vRm0/cOricQ3GnGH2Dh9
         CgMoMU1TZFlxFlENbHQ09K2Gjv9VzIS2VbZ97U3DT91X487f1JjV3C//9+yAz4ULPQAN
         9dpczVPTV8IuILdLRlPws01KjXmGNry2Zz5n+THXEOv8JIUvcjp0jawr0r0vXtS6uHcf
         ywgmbdYL+cOjQn/PF+uuyP18fw/ol8nj/P0tgSU4IZooYLhBOO5GEMbTWkMk6LwwFyEi
         gnLLwmPi8n8r0thu1N6qWQ0AuCxJ5HaoFBvSpXWB0uUEGYRgxkHlbS2Mo07COnB38l9f
         ynyA==
X-Forwarded-Encrypted: i=1; AL+hErHaDS/if6p1sZ5AFuV8SJ4hu+SIBxV27gfWt6yFPZbjpYWfKv6g2KPmrsUxNGrW33heJZrQsuGoEEo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbJHt0RW8KRZLPm2pkz6MsaT5Aw66WQ7G64dgdBSTuRjY8GWpC
	2tBqivhV2dnI08j7dVaFg6rGzZHO3o49CIuRtAOl7VPJEbwAaZM7SrfB
X-Gm-Gg: AZFdTZeCg3k4gbovUm5p3pinzIsVTICt5lH4ARk8E9Issw4NO4fIMCCDMqCrRp5Kb2D
	jFCZIJ2b11YAon4LWCS5/GKHVmcLfPZBKygcOC6EIP+Bw80rgxxPRKYhOkoPLqReYWLXzB49F2i
	8rv58x/vyIvvEYzXZ5Bzpxc5i8pwXM4GDnrrmwZwm9HReqYeV9c13Mm31sCXpHiIFaQj7O85jLl
	4qORkjpy7Vh/EADqoHK4KLOLMUH2SW2DTYnl9Ka+8kW652Xgkrktr5dJulH17RCfQZ5ndlo3ZHL
	lrB3hx95J8/f7YeScCFKWaYJwmv1n4X4IYklGp+1q+X5O6ifgzCdx3XEfJdsQuJFkSjAKJ8oscU
	CTKX1TZhW7HZ3njcwWz1PVAetitLibc31tRK2mQq3lWkBgvj1j0tR6+IeBQVMm664H7aVsmTmoD
	hhaR/NwKVLLjxh9WKrDSRgaPq72AUebnfHs3Hl2+iTnnBr1+iKagenNKcssCMC2CVWgbAGhlUPz
	VSJSIpa7Ux34yWBtghTMo7/KcjNPvS4uxtiRbG+bUQZ2XYunpur12Rr4WdIZmIj3yMMRbcidQZc
	yCxGv711NJU6NOqE0Wef+guh0mPLkVHH5SWTOHm23tO6sUFi2oAYHs7hnqSYZIgwkOd0/Wl0uAT
	aev3Wgrrs60TiFL9uNApIZdX0oTQG1/CnIAk3rNQL5JoBHk3yzKsb8aJgg5sHjCSLOYSht8kPf2
	/K44G9rySWs2E5WLp4qW4Cynk/2zWcGEhxXXtgahJTRQ8/S1q0BRbYCbzOUmBs87uWSTIgRXWV6
	72Bnc/XU37SKvgz07w+og==
X-Received: by 2002:a05:620a:448f:b0:939:fde0:a71b with SMTP id af79cd13be357-956248ca469mr3417450885a.0.1798476875867;
        Mon, 28 Dec 2026 08:54:35 -0800 (PST)
Received: from [127.0.1.1] (nat.dr01.bb.hop.net.rochester.edu. [128.151.150.104])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df42d52bsm2130065485a.19.2026.12.28.08.54.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 08:54:35 -0800 (PST)
From: Xingjian Du <xingjian.du97@gmail.com>
To: Dominik Brodowski <linux@dominikbrodowski.net>
Cc: Daniel Mack <daniel@zonque.org>, 
 Haojian Zhuang <haojian.zhuang@gmail.com>, 
 Robert Jarzmik <robert.jarzmik@free.fr>, 
 Russell King <linux@armlinux.org.uk>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Arnd Bergmann <arnd@kernel.org>, 
 soc@kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, 
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 5/6] pcmcia: pxa2xx: update socket timing after every
 CPU frequency change
Date: Mon, 28 Dec 2026 11:54:34 -0500
Message-ID: <20261228-reply-pxa2xx-pcmcia-13df5336f141@gmail.com>
In-Reply-To: <azHuLlLvU9BIKRlk@scops.dominikbrodowski.net>
References: <20261227-b4-series-1-pxa27x-fixes-v1-0-a63c1416be8d@gmail.com>
 <20261227-b4-series-1-pxa27x-fixes-v1-5-a63c1416be8d@gmail.com>
 <azHuLlLvU9BIKRlk@scops.dominikbrodowski.net>
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
Content-Type: text/plain; charset="utf-8"
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798476874; l=1187;
 i=xingjian.du97@gmail.com; s=20261228; h=from:subject:message-id;
 bh=s5LzedDv4yarR+Q2fCUeWbFir+Rh2Q6aAxmDllgtzYo=;
 b=hwhm9PIWS+pYk7lsPyzAvbma65vzH+/aN6HJfRb1YiVfzAbtu/ykLbJYTjgJTn4RzVg6Xr/nl
 MOsixI4RRggBPghEHfXqxhU6LFlkI9Zk458/4+z3MSF/9Zoy9GAHcxD
X-Developer-Key: i=xingjian.du97@gmail.com; a=ed25519;
 pk=GpFy4vAWEcPF9KpjB4bG0NmCI97UaWCgbQow8i5E0gc=

On Mon, Dec 28, 2026 at 06:05:50AM +0100, Dominik Brodowski wrote:
> Shouldn't pxa2xx_pcmcia_set_timing() be updated to make use of freqs->new
> instead?

Hi Dominik,

Unlike SA1100, PXA2xx PCMCIA wait states are timed by the memory bus
clock (CLK_MEMC, queried via clk_get_rate(skt->clk)), not the CPU core
frequency passed in freqs->new.

On PXA27x, the core frequency and CLK_MEMC are not 1:1: for example, the
312, 416, 520, and 624 MHz operating points all share a 208 MHz memory
bus, while 104, 156, and 208 MHz use 104 MHz. Passing freqs->new
directly into pxa2xx_mcxx_asst() would both miscalculate wait states and
overflow the 5-bit MCXX_ASST field (at 416 MHz with a 300 ns card, the
assert count wraps past 31 down to 10).

To avoid leaving a brief window of too-short strobes while scaling up
(between the clock change and CPUFREQ_POSTCHANGE), I plan in v2 to widen
the socket wait states to the safe hardware maximum (MCXX_MAX_TIMING)
during CPUFREQ_PRECHANGE when freqs->new > freqs->old, and then always
program the exact timings from clk_get_rate(skt->clk) during
CPUFREQ_POSTCHANGE. Does that approach look good to you?

Best regards,
Xingjian

