Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796877100;
	b=zLoJJkj3W5P1iA81yU53+zVKipPdS0o4GijNFKxuoqOAaWwjsDQ/X3Ast/SP50lj3+BT
	 p8tP4IBSoZ9Tac4WTjNEYanxAn0mfy4MquNRI10jRBZXvoHy+u2Hm71RiY311BQZdh3NN
	 jywCar/cfCAcMxOLX45bllXU5BZ2c4z1KudGkeu04BsDMw7q9J0janG9QmaH8sp5EpFfS
	 HoAQ28juWT+jxonfqC8XYzbwZbmuWavZ0rlzXDVakEc4RRM63tKmQ4eh/W55ckaDiR72j
	 Du7aAoieS7WfPiNs3ogPJvsPm6HfiRoL15LUIEmfxnzwr4lerJZYG1YLFO26f5pvCOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796877100;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=c8aTCGAdH1lyCP0IMCFPG8VwFmPzIJXN8BxvRm9D2SY=;
	b=t6NxfTr1y3+LuFCT/0iBJ8EfyOYOBR8lg91mFMFV9YM21oIANr8d+zjsoOf5RBI/dJ6x
	 uOmXnk5tAgQmadDd+QS5CMSvhEC8GcDb8HnNSJcTdBjeq5wJCwtA27ithdeI8D6dDiBY2
	 X1QHSjQa7IREOaItREQ2eaYpZUc0Vkzhi8DCheSFL3xoH7nn1tWQ+bu18Hp6YunoxP1nt
	 7QgpnCn7JCmN8xhqsVD+5lgxCJmGxVoFRxBdnHZfSU5+Nf+0+OSRTBfVu/0/79LAGOKNh
	 VSInb8nwuv3hZ7DCI1ucy6ODnZOyitkwpQIg2rUt87fNlOP1NzDlnINKh2QJF2zCt3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qd3uGqXr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FFE2606A327
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 04:31:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qd3uGqXr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDFA71F0092B;
	Thu, 10 Dec 2026 04:31:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796877100;
	bh=c8aTCGAdH1lyCP0IMCFPG8VwFmPzIJXN8BxvRm9D2SY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Qd3uGqXrBlELiwFkHIZPZNBuJj9cVeqxbvECwkaa8gBjR7Q5UA0K8kX/Y4MN4TEfE
	 lT55BBuG9kwSc56YE52fDNtNsSrgJSXeT2oL8KL150ofO4RME+XwFWAsFfJoU9ZhBZ
	 rd0EW1BqSconmN8cot53sZL//juAPFvlsZeJl2tQc4L3bP9JxG2AXWmtP956fhx+Kp
	 beogjOlmvn9bY+A7ItmudkKB9qJ/fsKU8aC0pbOZGK9i5SE6ezx0uBbEjUtcP5c7vd
	 22RUnb+qU7o9d0N2++CO4qBpkN6FoUWCLIErlV+e6Bb/WYKqP/XDxHHBcw679QlQwE
	 d47k1gegZmItw==
Message-ID: <sashiko-outbox-260184@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 2/2] clk: starfive: Add JHB100 System-2 clock
 generator driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Changhuang Liang" <changhuang.liang@starfivetech.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261210042413.44951-3-changhuang.liang@starfivetech.com>
References: <20261210042413.44951-1-changhuang.liang@starfivetech.com>
 <20261210042413.44951-3-changhuang.liang@starfivetech.com>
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
Date: Thu, 10 Dec 2026 04:31:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: starfive: wrong parent for JTAG0/1 MST_WRAP_ATPG_TCLOCK
  gates
--

commit f66a77810991f6b64aca6ddd692ac0ba632dd93a
Author: Changhuang Liang <changhuang.liang@starfivetech.com>

clk: starfive: Add JHB100 System-2 clock generator driver

This commit adds the StarFive JHB100 System-2 clock generator (SYS2CRG)
driver along with its Kconfig and Makefile entries.

> diff --git a/drivers/clk/starfive/clk-starfive-jhb100-sys2.c b/drivers/cl=
k/starfive/clk-starfive-jhb100-sys2.c
> new file mode 100644
> index 0000000000000..98c09e925ed41
> --- /dev/null
> +++ b/drivers/clk/starfive/clk-starfive-jhb100-sys2.c
> @@ -0,0 +1,113 @@

[ ... ]

> +static const struct jh71x0_crg_clk_data jhb100_sys2crg_clk_data[] =3D {

[ ... ]

> +	JH71X0__DIV(JHB100_SYS2CLK_JTAGM0_ATPG_TCLOCK, "jtagm0_atpg_tclock", 2,
> +		    JH71X0_INT_PARENT(JHB100_SYS2CLK_JTAGM0_ATPG)),
> +	JH71X0__DIV(JHB100_SYS2CLK_JTAGM1_ATPG_TCLOCK, "jtagm1_atpg_tclock", 2,
> +		    JH71X0_INT_PARENT(JHB100_SYS2CLK_JTAGM1_ATPG)),
> +	JH71X0_GATE(JHB100_SYS2CLK_JTAG0_MST_WRAP_HCLK, "jtag0_mst_wrap_hclk",
> +		    0, JH71X0_INT_PARENT(JHB100_SYS2CLK_JTAGM0_HCLK)),
> +	JH71X0_GATE(JHB100_SYS2CLK_JTAG0_MST_WRAP_CLK_JTAG, "jtag0_mst_wrap_clk=
_jtag",
> +		    0, JH71X0_INT_PARENT(JHB100_SYS2CLK_JTAGM0_HCLK)),
> +	JH71X0_GATE(JHB100_SYS2CLK_JTAG0_MST_WRAP_APB_PCLK, "jtag0_mst_wrap_apb=
_pclk",
> +		    0, JH71X0_INT_PARENT(JHB100_SYS2CLK_JTAGM0_ATPG)),
> +	JH71X0_GATE(JHB100_SYS2CLK_JTAG0_MST_WRAP_ATPG_TCLOCK, "jtag0_mst_wrap_=
atpg_tclock",
> +		    0, JH71X0_INT_PARENT(JHB100_SYS2CLK_JTAGM0_ATPG)),
> +	JH71X0_GATE(JHB100_SYS2CLK_JTAG1_MST_WRAP_HCLK, "jtag1_mst_wrap_hclk",
> +		    0, JH71X0_INT_PARENT(JHB100_SYS2CLK_JTAGM1_HCLK)),
> +	JH71X0_GATE(JHB100_SYS2CLK_JTAG1_MST_WRAP_CLK_JTAG, "jtag1_mst_wrap_clk=
_jtag",
> +		    0, JH71X0_INT_PARENT(JHB100_SYS2CLK_JTAGM1_HCLK)),
> +	JH71X0_GATE(JHB100_SYS2CLK_JTAG1_MST_WRAP_APB_PCLK, "jtag1_mst_wrap_apb=
_pclk",
> +		    0, JH71X0_INT_PARENT(JHB100_SYS2CLK_JTAGM1_ATPG)),
> +	JH71X0_GATE(JHB100_SYS2CLK_JTAG1_MST_WRAP_ATPG_TCLOCK, "jtag1_mst_wrap_=
atpg_tclock",
> +		    0, JH71X0_INT_PARENT(JHB100_SYS2CLK_JTAGM1_ATPG)),

[Severity: Medium]
Should jtag0_mst_wrap_atpg_tclock and jtag1_mst_wrap_atpg_tclock use
jtagm0_atpg_tclock and jtagm1_atpg_tclock as their parents instead of
jtagm0_atpg and jtagm1_atpg?

As written, both divide-by-2 clocks are orphaned and clk_get_rate() ignores
the intermediate divider.  Because JH71X0_GATE() sets CLK_SET_RATE_PARENT,
clk_set_rate() also propagates to the shared jtagm0_atpg or jtagm1_atpg
divider, altering the rate of the sibling apb_pclk gate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210042413.4495=
1-1-changhuang.liang@starfivetech.com?part=3D2
