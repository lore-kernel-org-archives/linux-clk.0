Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305888;
	b=K/KrddJ80UiQ92MhHlmUhqlvrD5QV/n4Zh2xmDG3azi27E2lTdf/7iGJaZqtC34jrfzM
	 rKM5YupahCIHXikVsY3aDI/7b+KVjYuvYwxEQNZDDk7QgFE/E0246/GMO6V743XMHqBRz
	 VCQTJfZFdmx8Mq5zkRp3k9YfhdA4nBEkVrggcoW3JAYCtH9kopy08VLuhLI30fDSqy5wc
	 uoLhzClSa/XaonlHbml4ogI18l0I1N6vI6fEWKTcnQhgXBwYScqq3mKJ9jm2vu0tA4wm3
	 /sgE+IJ+2emdtI+E3e2m8291EYaXt1VnGjtkbgpmlRHspiB1jgnWsDpAXS0HYNt+blQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=T+rWTAbMZ/2LPB5rUUkGLqdgqZQ+VV9lvF8K4LQnRJ4=;
	b=tlPghALji53wXd7VzVFnQkObmJrsf03WJr/INufWqEjXS5m9/hS2ciU6ke1V66NvfFok
	 EVwbytFs814RTQoTlb9hImnlmtybbZpLTog/by5wP66E1OZLaHVM40MdlWxmGEjbAohnK
	 CJvH8IIlXZVcsGzGCfa1jYvhiwqxnfTr5q+7jpPaKPIt0uiHybyjBpMZCys2njVjiK/qn
	 vHBLheM6jai3GmkCvq9MV5BahXFtPP9PhBDAvYI+onVsbnZWXv4ViWP/jO2xUL17OnKWB
	 EX1u9k5OpJrpg8AeiU1WYXxFyfo+PhIqGS3aDT1IoD3zpt5Wpa9vqQJ4lbuIbFxitZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LtLCflmH;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9663606A334
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 13:51:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9663606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LtLCflmH
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso145540305e9.1
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 05:51:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796305886; x=1796910686; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=T+rWTAbMZ/2LPB5rUUkGLqdgqZQ+VV9lvF8K4LQnRJ4=;
        b=LtLCflmHsqYKasSfKJmufO9Kc70c8DKf3kI6Wxse7YAQA0yzXhywskLn7ycMaQ5wyA
         A9tQ5cKbbJaBcVyQFqEoI3UqdMyZGcCw/BPUWceXc+aL4xCHpSa51KKA7yuAPKv8l4EC
         Ndx+PYkW7gB6KR+FphnOZH8604Zte30Uaabcs+aqas45eAWLjvopluWPGSFIovbAlBKN
         RJRh8gY6NkIyhNoNxiWn4Ai9jYLIPfW73TJsbqLlBrifxCL/Aigw+k+mi0JzHKvWSX69
         SfWhY0h8lT6jt0lnM8FpOCArft81NGA2yDh0c7nOgikn17yZIMloNr57Gh2kF6gi5zvc
         TkVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305886; x=1796910686;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T+rWTAbMZ/2LPB5rUUkGLqdgqZQ+VV9lvF8K4LQnRJ4=;
        b=HQ7pcZIO93DC5nxBb5znHaEGpPIBzEjZ3dIRaPveJvCu8KWI+Hlo6zEhaF8riX2idr
         avByelMuvWQ0FxL6jp8c9SyXnMMjFT10YSQX5CAeHQ+3mnFa+8N/Pio92FiiHftLIAK5
         sebz4+HwahLMquxio7aK5m2Aq4gqYKKXUjG1kX1XdUjtchRUA9Kfp/tDApWtwCb8ugPt
         yX7hOBCZf+fZe1rwc43RSG2KaSiyIgERe057N17rBZMp3w4Rw/dQ04B+os0jkGdRz7Ox
         fPgku/s5pFiAQmsajrBg6mjiSsrXskK9aYUVn0YIiUCt1Ey2pcN1pHyisBrp/fW05Lp+
         kF7g==
X-Forwarded-Encrypted: i=1; AL+hErGXbRzD7uTzY9yD5OU38VYyS3Z79XN8ktERaC1K9nSGF3Tg8ui8ek+kulTXwW1saOp9t7n2MhfXc0Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z8w3zuSKxJMNHKvZqtemd4ZwvswvI4ophlzo+Fxbkiui2xUDa7/
	oChPdOPCIXqzy9h2m5L9yER2rGYL6sZ5RBZpZMX0DXkWHzant9d8eT/qE+HxQMqnIWo=
X-Gm-Gg: AZFdTZcsQaFww0VRsXQWx15v9fyqArFOkmJVaeKzJC0zo5DbJaehhnqcRUFpRXe6yNs
	Sfwr9NoRZJpMGcD6g00e1Cxxy9zrJhjb/blDgTaPC/tBeWHFndGXv/8gd+JCTYxhOjV7t/JRXwD
	905/LkGpE0ZRH1NT/1iXkzDf9SPkm771DEQVTydZhtGDhJDgyUSfG7CA04Aq0L/Nbf8xrzVZoia
	lY8sF0wBqUXqkXw2aq5RCgjogBKJsfx8jzfL3mTgwxCESh3lA3No0t8OhDeVwrU8Mz+5qMOSa/1
	3E3kUT7vZbh/5S0/EAjzhRYcuE3NkjKquA90d1OlbOQnElD3h34QICtVNGdJ4kUYB6hiImbgKyE
	O59KgR4aErAHkQOFKFd5A4UjSOvErR7UNHrpVw+Sh9hkgjp4//lIcn77DoURn3u6z+4/xDETiFN
	XzonAkItMuj/NFN2bjEs5OqGim7YE7B0WAZ0zRSVb65o+zo3VnU0qmQvHnR59Lg5uEf01VQxbeI
	IezoZHcIccL0ZKE52tJ8ZsI3WEfBo9rKq5/j2DJU0qiPFXUj29focBtKWIhJZZ9BykdkEVU9QBq
	OwDiSWYA4TgFxT9teI/jsvqoOAtv14fEJt3dqx1EbjhBcBm3
X-Received: by 2002:a05:600c:a11:b0:4a2:e0c:2b0a with SMTP id 5b1f17b1804b1-4bb888120famr877160275e9.16.1796305886295;
        Thu, 03 Dec 2026 05:51:26 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbdff53b41sm89880155e9.0.2026.12.03.05.51.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:51:25 -0800 (PST)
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
Subject: Re: [PATCH v4 3/4] reset: toshiba: introduce a TC9564 reset driver
From: Jerome Brunet <jbrunet@baylibre.com>
To: Philipp Zabel <p.zabel@pengutronix.de>
Cc: Alex Elder <elder@riscstar.com>, sboyd@kernel.org, 
 bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, robh@kernel.org, 
 krzk+dt@kernel.org, conor+dt@kernel.org, andersson@kernel.org, 
 konradybcio@kernel.org, abelvesa@kernel.org, arnd@arndb.de, 
 gregkh@linuxfoundation.org, daniel@riscstar.com, 
 mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com, 
 fabrice.gasnier@foss.st.com, alexandre.torgue@foss.st.com, 
 marex@nabladev.com, changhuang.liang@starfivetech.com, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <177dec54772e01a5ee48feaf27fc600f7fd4708d.camel@pengutronix.de>
References: <20261201160810.2422466-1-elder@riscstar.com>
 <20261201160810.2422466-4-elder@riscstar.com>
 <177dec54772e01a5ee48feaf27fc600f7fd4708d.camel@pengutronix.de>
Date: Thu, 03 Dec 2026 14:51:24 +0100
Message-Id: <179630588443.3767986.11954138491151588195.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3284; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=6up20wntL7YVctkEeozkopSOIaV/xwus7cv2pL7X27o=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmCxXfsGRUWN7p5zH0QF2A7aQczi0eh7HM5fg85x5PTq
 j/N/uvSUcrCIMbFICumyFLDXS3+TlLry6zpOrdh5rAygQxh4OIUgIlEVjD809vRG72IZSffSYbP
 k3QUD3/yOJ+e+tVsLdP8TanmMfv1mhn+8K5PFBc3ZZordJNruU/65q0zny3c6BMXUPi0LX9rO0M
 dEwA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-12-01 18:11:39+01:00, Philipp Zabel wrote:
> On Di, 2026-12-01 at 10:08 -0600, Alex Elder wrote:
> 
> > Define a new auxiliary device driver that manages resets implemented
> > by the Toshiba TC9564 SoC.  The TC9564 clock driver creates the reset
> > device, which will bind to this driver.
> > 
> > The reset controller uses two registers to control a set of 13 resets
> > that can be asserted or deasserted.  Only a subset of the resets can
> > currently be managed.  The I2C and PCIE resets treated as CRITICAL,
> > meaning their state should never change (and any attempt to do so
> > results in a warning).
> > 
> > The MMIO region containing the two control registers is mapped by
> > the clock controller driver, and passed via the auxiliary device's
> > platform data.
> > 
> > The reset driver should normally be present whenever the TC9564 clock
> > driver is enabled, so have the COMMON_CLK_TC9564 config option *imply*
> > the reset driver's config option, RESET_TC9564.
> > 
> > Co-developed-by: Daniel Thompson <daniel@riscstar.com>
> > Signed-off-by: Daniel Thompson <daniel@riscstar.com>
> > Signed-off-by: Alex Elder <elder@riscstar.com>
> > ---
> > v4: - This is a new patch containing a new auxiliary driver for the
> >       reset device.  This code was previously included in the clock
> >       driver.
> >     - Checking for attempts to update "critical" resets is no longer
> >       done at assert/deassert time.  Instead, the reset controller
> >       defines a new fwnode_xlate callback to check it at "get" time.
> >     - The spinlock used to wrap read/modify/write updates to the
> >       reset control registers is now handled by guard().
> > 
> >  MAINTAINERS                  |   1 +
> >  drivers/clk/Kconfig          |   1 +
> >  drivers/reset/Kconfig        |   7 ++
> >  drivers/reset/Makefile       |   1 +
> >  drivers/reset/reset-tc9564.c | 190 +++++++++++++++++++++++++++++++++++
> >  5 files changed, 200 insertions(+)
> >  create mode 100644 drivers/reset/reset-tc9564.c
> > 
> > diff --git a/MAINTAINERS b/MAINTAINERS
> > index aa52ede9a1aa3..8fe319f72eace 100644
> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -28744,6 +28744,7 @@ M:	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> >  M:	Alex Elder <elder@kernel.org>
> >  M:	Daniel Thompson <danielt@kernel.org>
> >  S:	Maintained
> > +F:	drivers/reset/reset-tc9564.c
> >  F:	include/dt-bindings/reset/toshiba,tc9564.h
> >  
> >  TOSHIBA WMI HOTKEYS DRIVER
> > diff --git a/drivers/clk/Kconfig b/drivers/clk/Kconfig
> > index a3d89c55f17a5..c78c5a817adec 100644
> > --- a/drivers/clk/Kconfig
> > +++ b/drivers/clk/Kconfig
> > @@ -187,6 +187,7 @@ config COMMON_CLK_CDCE706
> >  
> >  config COMMON_CLK_TC9564
> >  	tristate "Toshiba TC9564 clock support"
> > +	imply RESET_TC9564
> 
> I'd make RESET_TC9564 default COMMON_CLK_TC9564 instead.

That was my suggestion Philipp. Both are Ok Kconfig wise
The idea with imply is both reference are on single side
Both Kconfig and driver string are on the clock side.

With default, the Kconfig ref in in reset while aux driver
reference is still in clock. It feels a little less neat to me

The reset needs to select the AUX BUS though

-- 
Jerome

