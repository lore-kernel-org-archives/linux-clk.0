Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797637027;
	b=4HsgGCcKnkDO2Q7sbWZykusP9UDBEJKkwgcu2IjAzWtsuPx/dAZaTAa8QPWXUWBm92Lp
	 OKxoMyfj65R75BEKNIzlIR90v9nmOISsLaT4MvLabuUo2UZIxPL9/Zj8ZJv49wMSAjpWe
	 5SkJ8l3uomG4MAtt2sdbt06SBcB2rKe1h1CernE+B1qXPZzUk76tyMnsvDxnKQQEp/hRa
	 V4ez5wbDhKz0drelUrGUurnuJ9Bj83Vv4SCFyFDoeqLZMf+VxqgrWJif6LzIEO1Uop7x3
	 77G3AL1hzASeX1fAOTiZ9VObQ76JG1Cfwq7+2Iy132jk8/oZFgrXzlvbUr5S6djFAbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797637027;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rhR0voTifHAve/kR2kZqr+2Cn2BEwPburGWtOHkE4Z4=;
	b=n9Y/Ugw6XWjM6p4eBFIH4K6EzLgu5uuVaKibef09QSozuLAtRIM1OUj1BLMcsmknWFbV
	 AOa3yhBgBL2PVTKEi7UJnRTABJtYXrTkl1qTgeO/iA7NFNO6PVntjLN6Fnqk+NBABzFZc
	 50MlzJZ6XL9b6a9sQp1+uaH8KbtVQiLowF48KxhqQoF9ZKho34d06WOIJplLVdJkE3Ngf
	 cO304lCzk3CC/NqGOkeKUCLtmnoaBY/tP/k9ZMDlpQF/ky59HKGQkk+LUxtkXH1a9z482
	 ATzEX5yfcITA4SVbrsC9pEqn8WP8oN/OxL3yD0haz6cgu7Pxspzd6sLaPHcHskj62ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NKwGdvhn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50B6E606A32D;
	Fri, 18 Dec 2026 23:37:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NKwGdvhn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D52241F000D9;
	Fri, 18 Dec 2026 23:37:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797637026;
	bh=rhR0voTifHAve/kR2kZqr+2Cn2BEwPburGWtOHkE4Z4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NKwGdvhnPEgPFnd72fkpC9gT5QGHUud1G9abaerd1ZEUhJ2675VtkFWLt0Au64eFS
	 roeiL8KTkKGZdfYVU2ZvExth6oEu4fhaVoj5YDoLOv6LYv4EhSBxn3j4+Vs+UxyNd9
	 rLrjx5Q310Fw8juQs8Wrmyvc4sJRQm7amngfdeEL0LeNzpNJkbyRLPJ52xqmQJvmfe
	 PN5qIUYdIbN4SmT6LJcpAiGlqVHJxCDHtY2XtkOrrV2ZdmgA/1gvRXYt6+tingYJtX
	 JJ2+DgHiG3OC209Xq43Q3JA88oYh8vyFQwgkSEvW2HOeN4nNAdazvlnDKJ+2nDPCPA
	 e1biXOWfm+Vzg==
Message-ID: <sashiko-outbox-278813@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 52/70] cpufreq: qcom-nvmem: attach the MSM8996 CPUs
 to their CPR domain
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-52-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-52-34de6f321794@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 23:37:05 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] cpufreq: qcom-nvmem: pd_optional checks property presence,
  not domain names
- [Low] cpufreq: qcom-nvmem: dev_err_probe() passes cpu_dev instead of
  &pdev->dev
--

commit 704b4756f6625c773aeca8212d4b7822905fa55f
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

cpufreq: qcom-nvmem: attach the MSM8996 CPUs to their CPR domain

This commit attaches MSM8996 and APQ8096 CPUs to their optional "cpr"
power domain when power-domain-names is present, and switches the OPP
config failure path in qcom_cpufreq_probe() to dev_err_probe().

> diff --git a/drivers/cpufreq/qcom-cpufreq-nvmem.c b/drivers/cpufreq/qcom-=
cpufreq-nvmem.c
> index 3f933a4345262..809fb25650175 100644
> --- a/drivers/cpufreq/qcom-cpufreq-nvmem.c
> +++ b/drivers/cpufreq/qcom-cpufreq-nvmem.c

[ ... ]

> @@ -556,13 +564,15 @@ static int qcom_cpufreq_probe(struct platform_devic=
e *pdev)
>  		if (config.supported_hw) {
>  			drv->cpus[cpu].opp_token =3D dev_pm_opp_set_config(cpu_dev, &config);
>  			if (drv->cpus[cpu].opp_token < 0) {
> -				ret =3D drv->cpus[cpu].opp_token;
> -				dev_err(cpu_dev, "Failed to set OPP config\n");
> +				ret =3D dev_err_probe(cpu_dev, drv->cpus[cpu].opp_token,
> +						    "Failed to set OPP config\n");
>  				goto free_opp;
>  			}
>  		}

[Severity: Low]
Should this pass &pdev->dev instead of cpu_dev to dev_err_probe()?

When dev_pm_opp_set_config() returns -EPROBE_DEFER, dev_err_probe() records
the kasprintf()-allocated reason on cpu_dev instead of &pdev->dev.  Because
cpu_dev is never queued on the deferred probe lists, &pdev->dev loses its
reason in devices_deferred and cpu_dev->p->deferred_probe_reason leaks.

> =20
> -		if (drv->data->pd_names) {
> +		if (drv->data->pd_names &&
> +		    (!drv->data->pd_optional ||
> +		     of_property_present(cpu_dev->of_node, "power-domain-names"))) {

[Severity: Medium]
Can this pd_optional check still fail probing when a CPU node lists
power-domain-names without "cpr"?

The ARM CPU binding allows power-domain-names =3D "psci" without "cpr".  On
such a device tree, of_property_present() returns true, so
dev_pm_domain_attach_list() fails with -ENODEV (or -EEXIST if
cpu_dev->pm_domain is already attached) and aborts cpufreq probing.

Checking drv->data->pd_names with of_property_match_string() when
pd_optional is set would avoid failing on those device trees.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D52
