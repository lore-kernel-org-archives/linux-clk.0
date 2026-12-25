Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216475;
	b=JAduULU9iYuv8kWbhRprhpUVkYvFLUcb3Ysg6tr91GTFvGrhx7vLX+Qk0QS+q1oJB8Fo
	 GtCS7tktRBx5IYmyiokZmxX5I1dU4zabiDZm12D0Hq/Tvwwq3Z2z/7/XX511YypUidBls
	 SDBxaCgqOoZhoqIOUBaRyMPCHYC2jvNyZZugvNn9jJOW7SwPAvTU5PM+89LSmnGvGoSDh
	 iPKCuaGJF+hDesK2uHPdV6PQOJwVwRYW5hcN+yC7MzOQi7VUDWCLm+KjEVACondebsUcz
	 pz3jeXyJf4SjA4cp2tKldRhOZCfS87ZdrAsj+P+FS+jmi1UZ2M78ONKosjZt8zEt7aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216475;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hCsRQCbrQpn1eK68trjW/tgGkuRBAIESNGHwUI3luUA=;
	b=xQdLUCv//jLEHDxNZpd4x/zGgFuaG9axtMNhxrXCSlAMFbBnVVxkmASNdzSz4a472nSG
	 ROYwc4OIXsoDJZNPsoM1tVPQeSi2Qa0bCQkfI2xlRhwCPWiGc5qT7glEE+n/pUsNKONEA
	 ujdgsHsGQwTSyEV+oQmys2VpGi8hHgHBkdhh0qAvhRO1yrdJsU+VGeqTM/h1+QYljYG9i
	 Y1xBz7j1kBjkRpKeRGiskSu/ixrV61iOP+gtxQfK/AAqcyf6d9YxZLp5dBO3m9+eZZwJn
	 t//OXv5/wu+cASwB5dGronDmdhOZRR4v17oftmoSR1Ki4G4l/f2khlH1V31Hru38SbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="CMz/Yb9k";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75F28606A31A;
	Fri, 25 Dec 2026 16:34:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CMz/Yb9k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5689C1F000D9;
	Fri, 25 Dec 2026 16:34:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798216474;
	bh=hCsRQCbrQpn1eK68trjW/tgGkuRBAIESNGHwUI3luUA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CMz/Yb9kgQdDJDkBzc7SGkIYD4WGA8ci/OPdA2iuLGgPnpNJObD2eVHy0FRr6Rl11
	 hQ/gBvYW3bWFWhKFl6etDh5acH3IKTLjT/zBcYshud0eENj1WzQewULYscCBfO11mK
	 cQkpPdt3ojCoYlD2QjyU12CRN8MZ5eXRnjGGDKr14NN5GRw8CTIGQiDgaULzpYgI7H
	 0kt/yvPDe0yGyvIdNcY5hcZrlIYztbLqnnZV7g2N1juZ++ljzwI00us9RWdOwY5QEv
	 5p9exU1BkRxK67CBpGSpcwjWPJ1ynRD+1axGJKk59MGc0Ga4Tc2bSzYQuy9WBfbP2Z
	 nu/P8Eu3+npxQ==
Message-ID: <sashiko-outbox-288337@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 04/11] clk: qcom: common: Add helpers to control
 clocks using CRM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jagadeesh Kona" <jagadeesh.kona@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261225-cesta-sm870-dispcc-v2-4-236c24399aea@oss.qualcomm.com>
References: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
 <20261225-cesta-sm870-dispcc-v2-4-236c24399aea@oss.qualcomm.com>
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
Date: Fri, 25 Dec 2026 16:34:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: qcom: stale regs member documented in struct clk_crm
  kernel-doc
--

commit c9b042006d60dae7cf9e6590d4a230740639b2b1
Author: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

clk: qcom: common: Add helpers to control clocks using CRM

This commit adds qcom_find_crm_freq_index() to map a clock rate to a CRM
performance level and introduces struct clk_crm to hold CRM client state.

> diff --git a/drivers/clk/qcom/common.h b/drivers/clk/qcom/common.h
> index 438fe5be56e1c..046644f584356 100644
> --- a/drivers/clk/qcom/common.h
> +++ b/drivers/clk/qcom/common.h

[ ... ]

> @@ -67,6 +70,21 @@ struct parent_map {
>  	u8 cfg;
>  };
> =20
> +/**
> + * struct clk_crm - Clock CRM used to communicate with CRM
> + *
> + * @crm_dev: Pointer to CRM device structure used to communicate with CE=
STA
> + * @regs: CRMC (CRM clock) base register addresses and offsets
> + * @max_perf_ol: Maximum number of performance operating levels supported
> + * @client_idx: SW Client Index
> + */
> +struct clk_crm {
> +	struct device *crm_dev;
> +	u8 max_perf_ol;
> +	u8 client_idx;
> +};

[Severity: Low]
Should the @regs description be removed from the struct clk_crm kernel-doc?
struct clk_crm has no regs member, so scripts/kernel-doc will warn on an
excess struct member description under W=3D1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-cesta-sm87=
0-dispcc-v2-0-236c24399aea@oss.qualcomm.com?part=3D4
