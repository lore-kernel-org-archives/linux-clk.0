Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798433277;
	b=U7Sf5rzh+tgLjh0O9/Ox/gyRCxbN5McElV5Id4BPh6eo/YsAaIa6aNtUdfE5UAaW9B2N
	 9g34vPXyy1gKL+tdVa8l9k3JW5AU4wNSbOKj494me4nkOxrpklDFrCUBMOImrCtT4owEu
	 qgUVEqjzRD3J7Ywptt+5+oKY8OWmMvBiYhZHf6frSWP9SvPNGEkAv4eBs06mM1Y2yg4uI
	 Kd7EIP3D2sBtIZgrCgh7k7Dne2z31Ct35G/xggE2cQTUr3xp4y8itP8iTJSeXOdRwQCFJ
	 oTlJ9n03/PQQDVtn6CBLp43NbOmGZ3AM6S0dE4ZAgMsNwmGr+Epr3OmstF1cU9v2syw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798433277;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RK2qdf3KZ+0s+sHsuhgiUHNN/Le/1fgdbjWcErvPIzM=;
	b=Zfb/0yZ3gnMibHEgaDTZxt1kUm86Fj/0yVdWheW4CdxmCm9Hmi3mDBX5CKzaQHFsNUvS
	 n4s3H3J7YgyAGhYcrGC3uoblSl60Dme2fJuNDomcUngoSgIWtxbNxgwhmW/W8zE74OP4O
	 s49ZS9ZdMwRu0yDNYkIepDNPAPV0CCUpoHKBv5AYac8XZ7O+f4qEGTpcmUXggZiQ2r+zl
	 HuZcID+X21uorh+cCiZ3BUHe3bEUTt8A4kPEYl7316dVtDywygDVxM/espukqlxwiCoTO
	 s08j4LHbHYZD4DEg2P+zgDhG5BDa0dascj9CJbo82Tp9/5Ty18SaH4GJ8wMflJ4camg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZDtwVwP+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 004EF606A682;
	Mon, 28 Dec 2026 04:47:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZDtwVwP+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA1DD1F000D9;
	Mon, 28 Dec 2026 04:47:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798433276;
	bh=RK2qdf3KZ+0s+sHsuhgiUHNN/Le/1fgdbjWcErvPIzM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZDtwVwP+VOm1YjDN6jbsNv6MYzjodTk6mYocouw0yRo4RpI6IL10JDPZik9K8x8VN
	 S9xOM31I4gwZN0AQuHe1BQqfGlsqr9prDUr23C8wyIPvY0/CFRRUl438qCCKTm3Oe/
	 ueHAAVGkjSaHMddMKWIw2nCd0slWMnEdUDp6ECCjVxB1O6vQLUA2b5ARi9oIvy7WwQ
	 TnvP11PThX47qol5hMlGWrGMvWuIisVUY2hDKOR/9Fc7ck4CHmhToUcuBNAeAV6F4k
	 Cc9UioBgXIzhliZsNCD0cOUyhL3n9ZUooDGjSvz4MtF1Z+4Zmm2hjyj6D/r2ZPBOU1
	 76DZUySsPyblw==
Message-ID: <sashiko-outbox-289981@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/6] gpio: pxa: do not claim the registers shared with
 the pin controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xingjian Du" <xingjian.du97@gmail.com>
Cc: linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org
In-Reply-To: <20261227-b4-series-1-pxa27x-fixes-v1-3-a63c1416be8d@gmail.com>
References: <20261227-b4-series-1-pxa27x-fixes-v1-0-a63c1416be8d@gmail.com>
 <20261227-b4-series-1-pxa27x-fixes-v1-3-a63c1416be8d@gmail.com>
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
Date: Mon, 28 Dec 2026 04:47:52 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] gpio: pxa: unsynchronized GPDR RMW with pinctrl-pxa2xx under
  PREEMPT_RT
- [Low] gpio: pxa: missing Fixes trailer for commit 542c25b7a209
It also noticed 1 related pre-existing issue this patch does not
introduce:
- [High] gpio: pxa: broken probe deferral in pxa_gpio_probe() [1]
--

commit 0e215d82575220c33e36a9ef47fa0949c3b857b6
Author: Xingjian Du <xingjian.du97@gmail.com>

> gpio: pxa: do not claim the registers shared with the pin controller
>
> When booting a PXA27x platform from Device Tree, pinctrl-pxa27x probes
> first and claims the GPIO direction (GPDR) and alternate-function (GAFR)
> register ranges at 0x40e0000c, 0x40e00054, and 0x40e0010c. Those
> addresses fall inside the 0x40e00000..0x40e0ffff MMIO region declared
> for the GPIO controller in pxa2xx.dtsi.
>
> Because pxa_gpio_probe() maps its registers with
> devm_platform_ioremap_resource(), the underlying exclusive
> request_mem_region() call fails with -EBUSY, preventing the GPIO driver
> from probing.
>
> Switch to platform_get_resource() and devm_ioremap() so the GPIO driver
> maps the shared register block without requesting exclusive ownership.
>
> Signed-off-by: Xingjian Du <xingjian.du97@gmail.com>

[Severity: Low]
This fixes the -EBUSY probe regression introduced when pxa_gpio_probe()
was switched to devm_platform_ioremap_resource().  Should this include:

  Fixes: 542c25b7a209 ("drivers: gpio: pxa: use devm_platform_ioremap_resou=
rce()")

> diff --git a/drivers/gpio/gpio-pxa.c b/drivers/gpio/gpio-pxa.c
> index 04c70798f7944..a1bd2ec190e8d 100644
> --- a/drivers/gpio/gpio-pxa.c
> +++ b/drivers/gpio/gpio-pxa.c

[ ... ]

> @@ -656,9 +657,16 @@ static int pxa_gpio_probe(struct platform_device *pd=
ev)
>  	pchip->irq0 =3D irq0;
>  	pchip->irq1 =3D irq1;

[Severity: High]
This problem wasn't introduced by this patch, but just above here
pxa_gpio_probe() breaks probe deferral [1] when
platform_get_irq_byname(pdev, "gpio_mux") returns -EPROBE_DEFER.

drivers/gpio/gpio-pxa.c:pxa_gpio_probe() {
    ...
	irq_mux =3D platform_get_irq_byname(pdev, "gpio_mux");
	if ((irq0 > 0 && irq1 <=3D 0) || (irq0 <=3D 0 && irq1 > 0)
		|| (irq_mux <=3D 0))
		return -EINVAL;
    ...
}

Because irq_mux <=3D 0 unconditionally returns -EINVAL, -EPROBE_DEFER is
discarded and the GPIO controller permanently fails to probe instead of
deferring when the parent IRQ controller is not yet ready.

> -	gpio_reg_base =3D devm_platform_ioremap_resource(pdev, 0);
> -	if (IS_ERR(gpio_reg_base))
> -		return PTR_ERR(gpio_reg_base);
> +	/*
> +	 * The direction registers are shared with the pin controller, so the
> +	 * region cannot be claimed exclusively.
> +	 */
> +	res =3D platform_get_resource(pdev, IORESOURCE_MEM, 0);
> +	if (!res)
> +		return -EINVAL;
> +	gpio_reg_base =3D devm_ioremap(&pdev->dev, res->start, resource_size(re=
s));
> +	if (!gpio_reg_base)
> +		return -ENOMEM;

[Severity: Medium]
Can concurrent GPDR read-modify-write updates between gpio-pxa and
pinctrl-pxa2xx corrupt another pin's direction bit under
CONFIG_PREEMPT_RT?

Now that both drivers map the shared GPDR registers, gpio-pxa serializes
direction updates with gpio_lock (and pxa_gpio_irq_type() omits it),
while pinctrl-pxa2xx uses a separate pctl->lock.  Under
CONFIG_PREEMPT_RT, both spinlocks are preemptible:

pxa_gpio_direction_output()
  spin_lock_irqsave(&gpio_lock, ...)
  tmp =3D readl_relaxed(base + GPDR_OFFSET)
  <preempted under CONFIG_PREEMPT_RT>
    pxa2xx_pmx_set_mux()
      spin_lock_irqsave(&pctl->lock, ...)
      val =3D readl_relaxed(gpdr)
      writel_relaxed(val | bit_B, gpdr)
      spin_unlock_irqrestore(&pctl->lock, ...)
  writel_relaxed(tmp | bit_A, base + GPDR_OFFSET)  <-- clobbers bit_B
  spin_unlock_irqrestore(&gpio_lock, ...)

Because GAFR and GPDR jointly determine pinmux function on PXA25x and
PXA27x, overwriting GPDR with a stale value breaks GPIO direction or
alternate-function configuration for another pin in the same bank.

Synchronizing GPDR accesses across both drivers, or avoiding redundant
GPDR writes in gpio-pxa when pinctrl owns pin direction, would close
this race.

[1] https://sashiko.dev/#/bug/linux-eeade8fe-2fb8-4df6-8659-f632e868184c

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-b4-series-=
1-pxa27x-fixes-v1-0-a63c1416be8d@gmail.com?part=3D3
