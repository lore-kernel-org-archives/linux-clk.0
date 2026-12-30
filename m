Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798670508;
	b=QjDG79dVSic4tnre06HIbShI9NYBTHyD7GiJk30kuIRssw+rdab17kM9Ds2PRELxZiai
	 +CIdW8mO7WBkXsHa/GAwwHHbTahv1QmtZei/dwBTKO6mekXrOfpouswFCFxG4C25YMceS
	 sTDeIYWe0XqEAzyNNVBHMW7PXMZ/adWAcU3zXO7fZj+n5ab2L5d1I2Wbc62PsXju5dgyq
	 et/BDPIvxluhMn/X6JyaZoP2gCoQRncryu//tZVUsz8sRjDFnLNJGbgp5W4+ipiJKyahb
	 3rr2F1WjEUPo2Zv7YFUZPN7oPGdh/60pcH7xtbIVanpSlp6fHhH2WG3SrRpeQAQMjuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798670508;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DMD+T5TcmRwCx+bRCEMLL5rwwYREEmCg3PZnfic/64o=;
	b=riKxFbVv25kDKK87+L/QjuGT2ODdfd6zRuzvZSZ0W6sdb3uwPEz+Fu+OVoapiACMsLcP
	 sZSjxLkdmKewCl5o3B7WutdGg0JxpwJ2Ih6PbGEVp20Ic6G4U4G+IGK7rJ6e+vL2bA0B4
	 fqPlMA04Je3O21NKBdnqcq2DHSPZWBu+3uevSVTjhddlt3EAW2n86CoddYL3d//aPFPaR
	 /YXGh1yKcbWisOLxi0f5rXClCC2r2SrFipS6YzNlI/YmMJORN9VIBfyASn3u5VysTC1DR
	 C12S9KDhFvVLroi4pj8ardrjIWfIt/kpOQ2+TyDxHsN1otfe7nPC0+qp/KC6Eq7MN+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nAANtc3d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8190A606A31F
	for <linux-clk@vger.kernel.org>; Wed, 30 Dec 2026 22:41:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nAANtc3d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77A2D1F000DA;
	Wed, 30 Dec 2026 22:41:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798670507;
	bh=DMD+T5TcmRwCx+bRCEMLL5rwwYREEmCg3PZnfic/64o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nAANtc3dLxgRV5Jd7gZRzApRgACfH9tmpmuXa6+FZFhIYHIn/rKLKkhF+2ksM9XM/
	 /zPItovFvGb8crGTXZyjYyaalK5v4XFQLnin0rORkdPGfbumA5KvkiAMQa33hO90k6
	 DwCoCzoDeV/NwkbYHxULkMERWJhXBb7KTbBvBfB8wdTT5bs6GjLX9WRxZ+txqPzAP+
	 1yB6g1DbITbG7c3l+nbdk3UCpNa2ha3SMbGhHayGS1a5GrP/TlQYA/J4zUZGjXvbZf
	 3VjAznygOaeP6x+eGV8XWjEyyepMk68X9z1+TQl0IPUiFZlFvpDyN7pwzRqYSWsfYb
	 n288jfpNsotiw==
Message-ID: <sashiko-outbox-293379@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 07/15] clk: do not follow a reparented clock in
 clk_change_rate()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jerome Brunet" <jbrunet@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <20261230-clk-ccf-range-fixups-v2-7-bfa55375deb0@baylibre.com>
References: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
 <20261230-clk-ccf-range-fixups-v2-7-bfa55375deb0@baylibre.com>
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
Date: Wed, 30 Dec 2026 22:41:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] clk: clk_change_rate() rewinds list walk and can loop
  infinitely on reparent
--

commit ece491c07022c019471e856388a8e4da3f7507ef
Author: Jerome Brunet <jbrunet@baylibre.com>

clk: do not follow a reparented clock in clk_change_rate()

This commit refreshes the saved next pointer tmp from child->child_node.next
after clk_change_rate(child) returns if child->parent is still core, so the
safe list walk does not follow a next child that was reparented away.

> diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
> index dd86e078c12e5..5f1c2a8ca3dd6 100644
> --- a/drivers/clk/clk.c
> +++ b/drivers/clk/clk.c
> @@ -2549,14 +2549,21 @@ static void clk_change_rate(struct clk_core *core)
>  		(void)clk_calc_new_rates(core, core->new_rate);
> =20
>  	/*
> -	 * Use safe iteration, as change_rate can actually swap parents
> -	 * for certain clock types.
> +	 * Use safe iteration, as some providers change the topology or use the
> +	 * consumer API in .set_rate(), and may move the current child. This is
> +	 * wrong: the framework is walking the tree. Without them, a plain walk=
 is
> +	 * enough.
>  	 */
>  	hlist_for_each_entry_safe(child, tmp, &core->children, child_node) {
>  		/* Skip children who will be reparented to another clock */
>  		if (child->new_parent && child->new_parent !=3D core)
>  			continue;
> +
>  		clk_change_rate(child);
> +
> +		/* The change may have moved the next child: pick it again */
> +		if (child->parent =3D=3D core)
> +			tmp =3D child->child_node.next;
>  	}

[Severity: High]
Can this rewind the core->children walk and loop forever if child is
reparented back to core?

clk_reparent() always inserts child_node at the head of
new_parent->children via hlist_add_head().  If clk_change_rate(child) moves
child away and back to core, child->parent =3D=3D core still holds, but chi=
ld
now sits at the head ahead of already-visited siblings.

For example, drivers/clk/imx/clk-cpu.c:clk_cpu_set_rate() switches cpu->mux
to cpu->step and back to cpu->pll on every call, which re-runs
clk_change_rate() on earlier siblings.

On i.MX7ULP (drivers/clk/imx/clk-imx7ulp.c:imx7ulp_clk_scg1_init()),
scs_sel and hsrun_scs_sel both share spll_sel as parent.  Each visit moves
the current child ahead of the other, so resetting tmp to
child->child_node.next loops between them forever under prepare_lock.

Only refreshing tmp when the previously saved next child has actually left
core->children would avoid rewinding the walk.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-clk-ccf-ra=
nge-fixups-v2-0-bfa55375deb0@baylibre.com?part=3D7
