Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797686387;
	b=KjsYUOQTlNBwz8e6F6t9qIkJOsVBwR3jxEMylsA2tBdm4mccdMc1uE8UeUl4fufCvWdK
	 ub0elgdzYLFg3X376JGQUBlLGz4nHIEO9xyIccHBpdYn8ER9q8hdjjsnN52jV1J1q4eyv
	 JGZhJ8rT6+NhnHWO5aQq5oh+QhKkDtz7RT5mFbjqLLCGW9X23xWTMB3vwkIxIdF9dTe5P
	 8jNLWMcTGRKqChSH9I3VWMHmWATTUMbAHikg9pYcu8exY7BBMlj5aT51IosZJteL6bfAi
	 NXTa6/sx06Aa94P+Q8lJCbEj9ccd9buyOzYIufeCLCFwHhODpDM6yUeqQaewAw9GDeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797686387;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=etH0WBiXtS7d/JVDDgut4RUygMg7Wxt7TlkZ+0Yucu0=;
	b=CsfZy814e1BLOyjYAjGc4K2GwiAcEEaaCZv1RWv6ohjF+TC55TR2zj1nP052znUeoAGI
	 hwZHdHXGjpj2Qp7AZDovq6YWEvQjLq7BPoTci63n7SsFv2Icnbgtnvv9ZDW/m69MBZkk8
	 O6jVsE+uL2PRLK7ImgdwjXcSdQ7MHIlVtm/qQCWD7V5guZ93g67DHwLF259gb2Mp2t4W0
	 sz9UQnYoepr1YJfbYP4nBKzS8uo57v2VsIAutA0bs/M7inm/br2x8EuRNlS0weW07GDz2
	 VtjFEHQSgmjRFIMdtZfezc9S5aXbVcNKD20mjMUWw8RnBH+vn4qFbsTQi9okTZrYHgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nWa47cbv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 723AA606A337;
	Sat, 19 Dec 2026 13:19:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nWa47cbv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E01821F000D9;
	Sat, 19 Dec 2026 13:19:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797686387;
	bh=etH0WBiXtS7d/JVDDgut4RUygMg7Wxt7TlkZ+0Yucu0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nWa47cbv0BC1kNL1q6FU3wL1s5KfALxv5fZhVWxlG3zhtGCcFY4gkzQbuUIA9jkZg
	 FouCL2YEkl49EYR+e/xqmPMT1zOnWoSSu3LsipziMOGwyLo5Lsy8wJV2k/g8hgDVZq
	 /l/5bMadDWE+uvKxUCi+MGVpoquAeRQB4ITIZGHdUUcN6dOH8yfkPusISmca4HVQ1e
	 AtjS9IQyEyIKpGwc0MKRPdxkzqENmb6hc8LgmzbnWiZLL3+kui/QoDbaJpCCEiLVaP
	 34O5g6n4LruyWhIB5Gd5nANH4zOxZl6qavgue6m3dz60qXCRqQElk54vJ9gR5Z+T9M
	 JUDE8opWynfhQ==
Message-ID: <sashiko-outbox-279472@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/6] irqchip: Add the Sky1 AUDSS auxiliary interrupt
 controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jelly Jia" <Jelly.Jia@cixtech.com>
Cc: devicetree@vger.kernel.org, dmaengine@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261219113319.2901444-3-Jelly.Jia@cixtech.com>
References: <20261219113319.2901444-1-Jelly.Jia@cixtech.com>
 <20261219113319.2901444-3-Jelly.Jia@cixtech.com>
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
Date: Sat, 19 Dec 2026 13:19:46 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] irqchip/sky1-audss: module pinning races with
  irq_chip_pm_get/put()
- [Medium] irqchip/sky1-audss: child mappings disposed before domain is
  unpublished
- [Medium] irqchip/sky1-audss: parent CRU removal disposes active child
  IRQ descs
--

commit 73d1f10ad0378bf79a6097bbc22fb8c6f30ba483
Author: Jelly Jia <Jelly.Jia@cixtech.com>

irqchip: Add the Sky1 AUDSS auxiliary interrupt controller

This commit adds an auxiliary irqchip driver for the CIX Sky1 AUDSS CRU
that exposes the eight DMA channel interrupt gates in INFO_AP_IRQC on top
of the parent CRU regmap and shared parent IRQ.

Link: https://lore.kernel.org/878q1xi3x6.ffs@fw13/
Link: https://lore.kernel.org/87bj6ti456.ffs@fw13/

> diff --git a/drivers/irqchip/irq-sky1-audss.c b/drivers/irqchip/irq-sky1-=
audss.c
> new file mode 100644
> index 0000000000000..d79a28e57da47
> --- /dev/null
> +++ b/drivers/irqchip/irq-sky1-audss.c

[ ... ]

> +static int sky1_audss_irq_request_resources(struct irq_data *d)
> +{
> +	return try_module_get(THIS_MODULE) ? 0 : -ENODEV;
> +}
> +
> +static void sky1_audss_irq_release_resources(struct irq_data *d)
> +{
> +	module_put(THIS_MODULE);
> +}

[Severity: Medium]
Can pinning THIS_MODULE only in sky1_audss_irq_request_resources() and
sky1_audss_irq_release_resources() race with irq_chip_pm_get() and
irq_chip_pm_put() during module unload?

Because irq_domain_alloc_descs() passes built-in kernel/irq/irqdomain.c's
THIS_MODULE (NULL), desc->owner is NULL for child IRQs and the IRQ core's
try_module_get(desc->owner) and module_put(desc->owner) are no-ops.  In
__free_irq(), irq_release_resources() runs before irq_chip_pm_put(), so on
the last active child IRQ the module refcount drops to zero while
irq_chip_pm_put() still needs data->domain->pm_dev:

CPU0                                CPU1
__free_irq()
  irq_release_resources()
    module_put(THIS_MODULE)
  mutex_unlock(&desc->request_mutex)
                                    rmmod irq-sky1-audss
                                      sky1_audss_irq_remove()
                                        irq_domain_remove(priv->domain)
                                          irq_domain_free(domain)
                                        pm_runtime_disable(dev)
  irq_chip_pm_put(&desc->irq_data)
    irq_get_pm_device()
      data->domain->pm_dev          <-- use-after-free

Symmetrically, request_threaded_irq() calls irq_chip_pm_get() and
sky1_audss_irq_runtime_resume() before __setup_irq() invokes
irq_request_resources(), leaving that window unpinned as well.  A
concurrent rmmod can hit a use-after-free on the freed irq_domain, priv,
or unmapped module text.

[ ... ]

> +static void sky1_audss_irq_dispose_mappings(struct sky1_audss_irq *priv,
> +					    bool powered)
> +{
> +	unsigned int hwirq;
> +	unsigned int virq;
> +
> +	for (hwirq =3D 0; hwirq < SKY1_AUDSS_DMAC_IRQS; hwirq++) {
> +		virq =3D irq_find_mapping(priv->domain, hwirq);
> +		if (!virq)
> +			continue;
> +
> +		/* Disassociation must not access an unpowered CRU either. */
> +		if (!powered)
> +			irq_set_chip(virq, NULL);
> +		irq_dispose_mapping(virq);
> +	}
> +}

[Severity: Medium]
Can removing the parent CRU device or unloading clk-sky1-audss dispose of
active child IRQ descriptors while consumers still hold them?

sky1_audss_irq_request_resources() pins only THIS_MODULE, not the parent
clk-sky1-audss module, and irq-sky1-audss imports no symbols from it.
When the parent CRU device is torn down, auxiliary_device_destroy()
invokes sky1_audss_irq_remove() regardless of suppress_bind_attrs or this
module's refcount.

sky1_audss_irq_dispose_mappings() then calls irq_dispose_mapping() on
every mapped hwirq, which calls irq_free_desc() without checking
desc->action.  Active consumers are left with dangling or reallocated virq
numbers, leaking their irqaction, the module refcount, and the runtime PM
usage count.

[ ... ]

> +static void sky1_audss_irq_domain_exit(struct irq_domain *domain)
> +{
> +	struct sky1_audss_irq *priv =3D domain->host_data;
> +
> +	/* Stop and synchronize the parent before removing child mappings. */
> +	free_irq(priv->parent_irq, priv);
> +	if (priv->teardown_powered)
> +		regmap_update_bits(priv->regmap, INFO_AP_IRQC,
> +				   INFO_AP_IRQC_DMAC_MASK, 0);
> +
> +	sky1_audss_irq_dispose_mappings(priv, priv->teardown_powered);
> +}

[Severity: Medium]
Does disposing child mappings inside sky1_audss_irq_domain_exit() race
with concurrent lookups while priv->domain is still published?

irq_domain_remove() runs domain->exit() before taking irq_domain_mutex and
calling list_del(&domain->link).  A concurrent consumer calling
of_irq_get() can create a new mapping after the disposal loop has passed
that hwirq and before the domain is unlinked:

CPU0                                CPU1
irq_domain_remove(priv->domain)
  sky1_audss_irq_domain_exit()
    sky1_audss_irq_dispose_mappings()
                                    of_irq_get()
                                      irq_create_fwspec_mapping()
                                        /* maps hwirq on priv->domain */
  list_del(&domain->link)
  irq_domain_free(domain)
                                    request_irq(virq, ...)
                                      ...  <-- use-after-free

Because this domain uses a linear revmap[] rather than revmap_tree,
irq_domain_remove()'s WARN_ON(!radix_tree_empty(&domain->revmap_tree))
does not catch the lingering mapping, leaving the consumer's irq_desc with
dangling pointers to the freed irq_domain, priv, and unmapped irq_chip.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219113319.2901=
444-1-Jelly.Jia@cixtech.com?part=3D2
