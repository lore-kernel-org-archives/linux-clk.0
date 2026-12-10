Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874902;
	b=ky+zhryk9lqAkkKyuj3SZKTPtF9st38EKE1CHf6IIWjhc/z94llfTNW+FhXGQBRzgCmj
	 xz+mkS3ene399zuHPZmwpQVkUFk9hUxxD7UTzYwmQL7Wd0iZunX1z0CxOIZKTZhaWfb1A
	 oLZiC5l6Dnjw+JC3pzS4hnnZOHd5R4lHu61GcJ3o0pGMVfiPnwhguFhA6TgJUlCmRnAgg
	 OA57PH2oIiMgEWNS/f8T1fP1D2fH1sxzrSQVbjC9RZpg71CE+ZWToLRLOr4YciESUGTWm
	 Cr938lOHMEeXSL2yg/tHu7jU/O1KHuwpazdyN+krudI99j7VcVIf/1IhyM9TvCb26xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=RVnwd3U7phxgt71TN2mvKlqPbjz21o7slweFZImCUcs=;
	b=5QrN6ZL1wAvd7yDACZ9M2XbzDC3Fhbwn4Aypy9B5Bvla1ISRG3OFbIJO3Xs/joCHHEsg
	 ycC9g5guUN4HYlJYe2HDMFTpJ3p8TVZd3HodiSuOSY5t5Rse7XnVljCfKBB4a+rofCu/z
	 3VnhdibFxz70dkpB5nqNNt/1sseS4fPe6sLG3ofyaFrxohvbsheUMMmr97uC9WEzrtV4w
	 edJYO5diPu7kUKoQSoHwc5U8xRdbFZYsnFz0RlMwx4x4QoMV/5pJLw0kAkUEYihuWIMKp
	 62w8HFzeetFdxSMGShytvOZguJISupWjG8wpbYQg97fbiZs8tNdriANG1jQKOe7jY2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HrkbsYou;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFBB5606A331
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 03:55:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFBB5606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HrkbsYou
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-48e09aa5264so79487f8f.2
        for <linux-clk@vger.kernel.org>; Wed, 09 Dec 2026 19:55:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796874900; x=1797479700; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RVnwd3U7phxgt71TN2mvKlqPbjz21o7slweFZImCUcs=;
        b=HrkbsYouR+p2roztRPGiKwBX+XW+0CRlodMjK/k233Tk74gTNZOeY/WsMLETVT4X47
         JvQ3HrIbzr6MKMQ4a0VvyuYdO+Alu/8XqhXRbQstkLIP4T4ZNlmegReh4cnbStkxbfXw
         pOmWxwDFIlhXMcVCgmTRig8tTVAtOzPblw0Xk2NDaHcOOVS6hdKEVE4LGWM7gQ9UGZ5I
         3PdvAOlI3Nb8akytaDu7VchIO59v3cGVXBHPptUbuNId88jLjXfYySs/XtgiVQ/cG0Ap
         jKNIIQxra2dMa4dXOdAf8K8Z1vL9xFyWcrbAOlJfe33Xz8+jO2qWWN9ddDtbd3Q/k1cR
         tTaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796874900; x=1797479700;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RVnwd3U7phxgt71TN2mvKlqPbjz21o7slweFZImCUcs=;
        b=1YiDvERX7WIgWSCIVqKVuS5ey0RgRbaQxPkTaprjgSEeVWyIFeS1cxTQF2HIPzLCVO
         tWGybgYI98Vbm7SnbdC730lcG7Iuyn7QO/KMt5Nb4cWhyaGSPvXdAjIQemIwB+QqkgAk
         PaLZQWAzRLA3qv7eS02eRICGoSvT1wq80amSZSoPtjSB7bjJAPAcMKFDhj33l7NpXYqa
         hlWtcXvg2Ycv8PiVnNievQo7FXOU8Ok60adfoPvunDZ6tMn2YJWkINCj2SL4SPg9SH1o
         b3c0jSwZPcw7SteQuEaHw/L9Q8mfc41XPHFw0JWwjOqQV+usFS5Ruc5HytiGN3kc/6aM
         xnbg==
X-Forwarded-Encrypted: i=1; AL+hErEB89wUk06wNvcnbUdKy+ahO16dry4MDe9geA6UQl8LczZStS8ff9S2zN82TLZSfRd35vxBGBtDcNE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHbosNnLQuQei6W+XspviIzM0xbSf+JQZIwxStwmjhJXv88E3K
	1n7SPSANsqU/raFo0td17jkw/CziHwK1xbEQbKDDyaaq7hEnAKfUhT8vtFBxeIsjDok=
X-Gm-Gg: AZFdTZcKeikwUB3AhkOT1S9y6yW+9j5HxdvDVEqqk28ZsEuIB1uUJ9V/F9/j7/7qE7b
	qKbd7Z8VVNAWkJY+d8P9reK1o7WUAukLoEqis2Gmw+JA+aWajK+5DO9HU44h3svsTjUy903QuN8
	JYsdIgYX8dNxpoUuiVmRrW+upSMOqiveoBzvkOHh59/14k5B4AyphmFvZ1FmCHTxET6LiLXOQ1l
	Czkqhb1OLm961RAG9Ejfw5FsmmYHZFPTcWuuyEB2eLomriqzVM5bx/c2h4fFuMUHovNQWu+lamh
	R0QHX8VJspILMnCqpYiwLrNjfattGDH3qfzNZ7X0z0UMh46GoPDRiOKspx3mO28TCctUGfwHL79
	/Pl91DZX0VUMmSZ9YqjH3ah5o94EtBM13WxLC3NMI9v1VXobqnx1Jm8fc0SfgN1MRnuXhBZfiCW
	VJYIIbD3hVPuS6y8PTERYZlRPkqHtGDBO5yEK77RvcJwT3uWdXzpyuHv7BhyU8pM7z2Myrcn2uz
	P5BLhVS05OYedXCfa61S7rzcLk7/GNO6BS/Fmxv+1uaUVEzOYkMp27yuqmJFvhdrO/D2uWTBZ0A
	V/+IAG6ZR3/cixbm4XKQa3oJEdIP2elPhO1WRfFXZenxaOse9tEuAxtDEd1QxftDRSbDfcF3+Rx
	MNMmRauziskgYMHlt/fQWaAy8bYBad2jIlEGQGlFW7xTd9B/fdSmfUIF4arAip0bhZiEb3ciSqn
	Eug72YtV2P0QFTM/r/q/Hl+WNY5+9JV4UFN4FzcFlc
X-Received: by 2002:a05:6000:61e:b0:4b7:70aa:4553 with SMTP id ffacd0b85a97d-4e04737be0amr8815606f8f.38.1796874899884;
        Wed, 09 Dec 2026 19:54:59 -0800 (PST)
Received: from localhost (cmbg-19-b2-v4wan-170160-cust746.vm17.cable.virginm.net. [94.175.82.235])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c81365sm10434689f8f.52.2026.12.09.19.54.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 19:54:58 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 03:54:57 +0000
Message-Id: <DNGQZNYGQFTZ.22P4JMZZHCQ8M@linaro.org>
Subject: Re: [PATCH RFC 1/2] clk: add CLK_GET_RATE_RECALC_ANCESTORS flag
From: "Alexey Klimov" <alexey.klimov@linaro.org>
To: "Jerome Brunet" <jbrunet@baylibre.com>, "Tudor Ambarus"
 <tudor.ambarus@linaro.org>
Cc: "Stephen Boyd" <sboyd@kernel.org>, "Brian Masney"
 <bmasney+clk@redhat.com>, "Jerome Brunet" <jbrunet+clk@baylibre.com>,
 "Krzysztof Kozlowski" <krzk@kernel.org>, "Sylwester Nawrocki"
 <s.nawrocki@samsung.com>, "Chanwoo Choi" <cw00.choi@samsung.com>, "Peter
 Griffin" <peter.griffin@linaro.org>, "Alim Akhtar"
 <alim.akhtar@samsung.com>, "Sam Protsenko" <joe.skb7@gmail.com>, "Thomas
 Turner" <tturner@lineageos.org>, <linux-clk@vger.kernel.org>,
 <linux-samsung-soc@vger.kernel.org>
X-Mailer: aerc 0.21.0
References: <20261206-e850_acpm_clks_unstale-v1-0-3eda94959b0b@linaro.org>
 <20261206-e850_acpm_clks_unstale-v1-1-3eda94959b0b@linaro.org>
 <179682995558.3916230.5696101536391650779.b4-review@b4>
In-Reply-To: <179682995558.3916230.5696101536391650779.b4-review@b4>

On Wed Dec 9, 2026 at 3:25 PM GMT, Jerome Brunet wrote:
>> Some clocks sit at the bottom of a chain of PLLs, muxes and dividers tha=
t
>> can be reprogrammed without the clock framework knowing about it. On
>> Exynos850, for example, the ACPM firmware reprograms the CPU cluster PLL=
s
>> on DVFS requests, and potentially on thermal frequency scaling events.
>> ACPM controls different clocks; DVFS clocks is the main usage at this
>> point.
>
> Yes, but working behind the framework's back and expecting it to keep
> up just can't work. The framework computes and caches rates from a
> topology it assumes it owns. The flags that bend that rule are
> workarounds, not a model to extend.
>
> We are receiving more and more (AI assisted) core changes and, TBH, we
> are not very keen on taking them. This adds complexity to something
> already complex, to work around something the driver should not really
> have done.

The flag idea originated during discussions between humans.
AI helped, especially with noticing missing tests and implementing them.


> For now, I'd rather clean up the framework and remove flags like
> CLK_RECALC_NEW_RATES. It is another Samsung specific flag, born from the
> same problem: the cpuclk notifiers rewrite the dividers behind the
> framework's back, so the core has to recompute the new rates after them.
>
> On Exynos850, which side actually owns CPU DVFS: ACPM or the cpuclk
> notifiers in CMU_CPUCL0? Both reprogram the same PLL. If it is ACPM, the
> notifier path should probably go for 850 rather than live alongside it.
> For the stale rate itself, I'd rather see the ACPM clocks as opaque
> firmware endpoints, without the CMU parent, or the firmware reporting the
> rate, than a new core flag.

AFAIK both Linux and APM (with ACPM firmware) have access to hw registers
including CMU blocks. From a design point of view, it is the ACPM that
should be the final arbiter/controller since it can receive requests from
different software entities about the same hw blocks or maybe act on its
own.

clk-exynos850.c currently does register exynos850_cpuclk notifiers
(CPUCLK_LAYOUT_E850_CL0/CL1), which were added before ACPM support existed.
Once Exynos850 switches CPU DVFS to ACPM, these CMU cpuclk notifier paths
should not be used alongside ACPM (we may need to keep existing DT clock
ids valid if older DTBs reference them, needs to be checked).

We wish that ACPM had both set_rate and get_rate commands implemented but
it looks like it is not the case, at least for Exynos850, though might be
the case for other SoCs. So we don't have working get_rate from ACPM;
get_rate responds with rate =3D 0.
That's why there is CMU parent and this RFC to create a workaround.
We also tried caching rates but ACPM maintainer wants to see what
downstream implementation does for "get_rate".

> Samsung could definitely help there by moving the DVFS code out of the
> clock notifiers into a proper cpufreq driver. That can be done with an
> auxiliary driver, to keep the DT ABI stable. This concerns the
> Exynos850 cpuclk code too. That would help us tackle the framework
> problems, and eventually maybe give us some wiggle room to consider
> driver-specific workarounds. Right now, it would be more debt that
> gets in the way.


If a new flag a no-go at this point then we left with the following
options:

1. Caching rate.
We can do one-time CMU clocks rate read during probe/init and not
register ACPM clocks as childs of CMU clocks.

2. Basically implement what downstream does, read one or a couple of CMU
registers and find a match in a pre-defined set of values and get PLL rate
from that table.
For most ACPM clock we will need a table with PLL rates and set of hw regs
to execute that.

Do you or Tudor have a preference between 1 and 2?

Thanks,
Alexey

