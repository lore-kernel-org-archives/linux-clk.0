Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832867;
	b=f7pIZ8514tvJH+4EemXkg2f4AGwVwP0hBB8PAQ8ehWh3SxyyRkjR+mW2LT30KAgZrZOk
	 y/Pr7w6vQTKRBMQtCxdALRu4agADDWwVHMq9upKpEqB+k+kDDqlD8SpPqkk0HH+/u/j1p
	 SVtIzV4IYwjPe+2BZ4bnvhBuWwOGXQyFRMD3tjdJEJGuGXZ/sBt2oG/q/MknaTUeD3aya
	 WesgdO19jNPJwKsVkMm0f3uf6bf75e9FptwOtN1qnwv8EPzLfO0FWDAfp2DxGGxHyOzK2
	 9p+GzIA51yqVuk/7rW84mqqI6+You/kiS1P+XxaIJYgNSszcgwLG+tSolsWo3fhxlnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=cik8fphiM5dB5uywGL1IHz3TFXyzIS9kcl+fGmxE/C8=;
	b=qZZycd9WrDVn3XJPryIgX+mSZyOdIcjhr5W0/G5QmPg5KNzf74EcnQjdot5yJtdHpBhU
	 FgEGM/jS+f1c5it/Us4rZTwT2sbg2UYGY4EpJQOz2tVaNX7EIt/DudFvsCy262MH1WZD6
	 U8wI72JGpWWQGiKvWcAQHTh5sNOWU4FS7NMKeyoVUVh1ut03oqVBtUz+dl9CBWUJQ+wS4
	 UzQXb/80HhoYQz5BKZzhODChn/qesxJD2cKB1g35O/GM5f359sMKtlRfGT74ehLKb0wEW
	 PThj0lXYwHFavpGbnZV4na+EwNScQyP4PoKXE0fXhm7BZqQyN9wHDHUOLlR3DaisQyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KvEy01ao;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23D26606A31D
	for <linux-clk@vger.kernel.org>; Wed,  9 Dec 2026 16:14:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23D26606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KvEy01ao
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so9736595e9.2
        for <linux-clk@vger.kernel.org>; Wed, 09 Dec 2026 08:14:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796832865; x=1797437665; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cik8fphiM5dB5uywGL1IHz3TFXyzIS9kcl+fGmxE/C8=;
        b=KvEy01aoSdk9bGcb2MCO8n0xoKvZ0txc7TJNZUq6aqgcM34geVMfR4EQ11QqNsnJcb
         1fmZ1RjIIakkxXxtAk+j6CbzPBCec9Yw5eV8kZA1nflGOOfZp2aiE1CfLq1ibskUeV+H
         Qx1sl5JyQkp7Di8hO6lc2YRZTszdVzV5z+YWyz/2/4J2prYF5Wtx9DaTEtwU2V3LEzSD
         KMmOLYEdRUcJ60HNqxAuT61UjYn5zQmN+cpS1N6aIAdY0k6DfZZ4r4LJ6Qx4PeErWJxK
         S/mNZzDwOX/8u6+jq0/j10xYXnw2TsacxNMyQIb180HG9OQf7haVSmtBiocsWm9iFfqO
         el0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832865; x=1797437665;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cik8fphiM5dB5uywGL1IHz3TFXyzIS9kcl+fGmxE/C8=;
        b=u9qnUrDZMuEHbD42RZiBI4hC+RCUblkf4V45hPxnyEYdavLpnILvHh1gaiPKC9ZQww
         65JH5PfIwysuaeBRA0hK3teEreEsAGadIgDFwBjrCrbByShualDqK+9VudtuHKLL4xt0
         /AMMYRJDfMxhocGhJtuUx1aj/W/smJC1m6Z5jUIaTPRXYFZba4ZQCVWGHj1ij94dQLrb
         LbH7UatYhvlVE4A118jl8zm29hIZNWb5iF1DcbofTn4cKVd8ShMMPWV8GSDl6tjbRNce
         mNKjngzEiLJ+wu7X2uBFjAYzNYOks2UQIurGj1rxehcOMvoFuzWTFDaEDE5Ylor/hy96
         jcqg==
X-Forwarded-Encrypted: i=1; AL+hErF2l6zc2iupZ/tX38HgD84aApgUlCvAOdcHRHlGw2J5yN5GanyrcV8Tl3eZPn9Th/3ZPmprJPoG0jg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9q3p2Es1a61r57frY5r+8y7uI5SP7j0aiqFRgmIgimhA3Ofe4N
	D+flTrSyltx2aV5fwnY50FFgyVq+8QTDaITl/KrwjvhmStWzcpYIX3th
X-Gm-Gg: AZFdTZdB660Bvk2gYDiXGNXrzC88lPiaGXdgFzeocH8KDfdBy/4QMzLisw4mZYo1NV/
	NYJXf6scNccHAhNqWgq9Eoydgbn6KxKlh/rIXB5ZxWByQhONSv27OSQ4G0tAFE0OeeUFgXl3ln9
	mB7xPHJ0KLmBw5EgLIEnxc0t/BbJLLN5yq+azjyYdhP2MSO63AcZ/7va598KAyi8EsFfOLhRoUB
	L2wRY6aJ26B14AQb/W4SlTydrTLMmXZr18PX/lolXbZf4mc6zFJeFvsx/AD2qibQxnv8eYfUW96
	jJEpu6qkWwY42Ph6LNx+N9lHolBPiVsbRJcFKu52trn1IPjEttWzo/evqADi3Hwduw03de5tJWQ
	hgzUDGDhn60aQoMY3Ye666ELPxXz5LFRAGXhplz1tE+O/3e0j8DAawdZqiWgL8REafAi4Qp2qZK
	J7ajvDOUCchZzY2qo0KV5AMVAjsY9kkGNBHSAeJWb6Nbmup8ktPpTDxMfx2yLm/p10cAASryUoV
	hhNOaTiCCnq3c2om7zOmITTEdDGK7VkueQ8MQUaclq52JIUQfWFui5shs6kWKxhAt5NPVNEcRQj
	iL34n7dtppd15gUaK38YEY3MQ/x1Jp5Cn/4dCIXLzFdykfcjTxatGHNVxlx6FYIiefFWnkziw2k
	F9GcqZTyRCdhRKlDBrW2k36TYmIj2StptEy5VSszhkYK7or1z
X-Received: by 2002:a05:600c:6388:b0:4bb:7757:fe6d with SMTP id 5b1f17b1804b1-4bc0ed27e1cmr63348365e9.11.1796832865386;
        Wed, 09 Dec 2026 08:14:25 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d99d2dsm48309235e9.8.2026.12.09.08.14.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:14:25 -0800 (PST)
Date: Wed, 9 Dec 2026 17:14:24 +0100
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-gpio@vger.kernel.org, linux-pwm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH v4 2/8] of: property: fw_devlink: Follow GPIO nexus maps
Message-ID: <bgmx7yfxjcgcpxakgjjjfl2pqzwwltgquprxvaunfqb6r6ubxu@weqxkwmbhicc>
References: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
 <20261209-fw-devlink-nexus-ready-v4-2-f3b591e01f1e@toradex.com>
 <sashiko-outbox-258526@kernel.org>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-258526@kernel.org>

On Wed, Dec 09, 2026 at 10:38:46AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] of: property: parse_map_prop() NULL return aborts
>   of_link_property() early
> --
> 
> commit 62c2a68c52f4746073c3461094b098c6741b3a49
> Author: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
> 
> of: property: fw_devlink: Follow GPIO nexus maps
> 
> This commit switches fw_devlink GPIO property parsing to
> of_parse_phandle_with_args_map() so that GPIO nexus nodes are resolved to
> the actual mapped GPIO providers.
> 
> Link: https://lore.kernel.org/all/juuc4af7ndbajcl7gzf4tg5qz2q2j5tt3rvql4jbauradujrre@gc5nbdhhixaf/
> 
> > diff --git a/drivers/of/property.c b/drivers/of/property.c
> > index 51db25cbcd4e8..3237361704d6d 100644
> > --- a/drivers/of/property.c
> > +++ b/drivers/of/property.c
> > @@ -1311,6 +1311,19 @@ static struct device_node *parse_prop_cells(struct device_node *np,
> >  	return sup_args.np;
> >  }
> >  
> > +static struct device_node *parse_map_prop(struct device_node *np,
> > +					  const char *prop_name, int index,
> > +					  const char *stem_name)
> > +{
> > +	struct of_phandle_args sup_args;
> > +
> > +	if (of_parse_phandle_with_args_map(np, prop_name, stem_name, index,
> > +					   &sup_args))
> > +		return NULL;
> > +
> > +	return sup_args.np;
> > +}
> 
> [Severity: Medium]
> Can returning NULL on any error from of_parse_phandle_with_args_map() abort
> of_link_property() before it links later entries in a multi-entry GPIO
> property?

Yes, for an entry that its map routes to a disabled provider, and also
for one that matches no map entry. The same applies to the PWM and clock
patches (5/8 and 7/8).

>
> of_link_property() stops iterating on the first NULL from s->parse_prop().
> Previously, of_parse_phandle_with_args() returned a disabled or nexus node,
> allowing of_link_to_phandle() to skip it while iteration continued.
> 
> With this change, if an earlier entry maps through gpio-map to a disabled
> provider, of_parse_phandle_with_args_map() rejects it via
> !of_device_is_available(new) and returns -ENOENT.  parse_map_prop() turns
> that into NULL and terminates the loop early.
> 
> All subsequent valid GPIO suppliers in the same property then never receive
> fw_devlink links, breaking probe and suspend/resume ordering as well as
> sync_state() dependency tracking.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com?part=2

This seems like a real problem, since the of_link_property() kernel-doc
says that a failed attempt to create a link must not result in an
immediate return.

The impact is probably low, though: the consumer itself still probes,
and no in-tree DT uses gpio-map, pwm-map or clock-map yet.

One way to fix it would be for parse_map_prop() to return an error
pointer for an entry that exists but does not resolve, and for
of_link_property() to skip it.

I'm not sure if this is something we should fix now in a v5, or to fix
in a follow-up.

Kind regards,
Ernest
