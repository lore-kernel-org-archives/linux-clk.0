Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650411;
	b=QbEaqQ+MbuSzqTvN0hEGmUm+4tLxiWWOvh6wkGbGOdWDFvjjS735BkNCEFut9EefLHEx
	 qyD/r8dym3tY0bx0bi/sXJ8V5iHtdYxkkHQXjPvbGqp3/H9HJvJFZZfWhd3eHpfvm7Iru
	 oRzi9Vnu+UZ+JJ5Cy+42VOGHgUQIameiWD+x31z5rnSYkA6AspauAeLpz7I7hy811uFR2
	 IhclH6S7lU4G1HO4Sm/ZA3j0o/bsEeKN4Pl1fp/xPvKcJ0iK4l+KpZYuXN1mG48w79kIt
	 wx1lPk5vOipZtW0549y1vvdOBiyO9jfpvCTXzCbKnn4u5a7ONSu2AeCWRUe5R0uacxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650411;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=mREW1qET2a7CsYM4vkKot1GjWvk5zfmnAglgGt6dpus=;
	b=1C2Qyam+86Waa+TO1iL3Sm4tond0KlX78d0EyXwRXWGpTRtZ/oAGpFjimQlWxJja2VPy
	 zaoYDgETo+oaSbgps4JLUCrYsLjB9SQ4mJ5RS4cHCjSC/tJrHS+yRAkiq36BYwXuJolPo
	 uAs0p4j1sc8HgkIL0y6K6IRnSaobaJOp3x1GRQmEKEkZYVvlrAVrMBGgprph22g0F1Ysi
	 i6hI8wfmU9x9TIm4xmZK21dm0m9Ua0W/CCXLEMwuNo++YderMFOY9BFw4E8OwjqPWnCM9
	 cntak9GB3APN/g6pj0RR6id5J0CbiRYraQGQU67+kZs4okrFOaDKnPWO22T0K6/wzBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EYjGjVjE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 383EF606A31D
	for <linux-clk@vger.kernel.org>; Mon,  7 Dec 2026 13:33:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EYjGjVjE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0A4C1F00A10;
	Mon,  7 Dec 2026 13:33:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650411;
	bh=mREW1qET2a7CsYM4vkKot1GjWvk5zfmnAglgGt6dpus=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EYjGjVjEiw5xJGvPr57Ez2IhratI11gmCneCnR9Z6CpeDUUiFmAHGX09gw3EL91A8
	 EGs0RzykQCoMh9kFwhVqI3UqnYkBUSsctW6iJJICSTDrMlNQR8bJoIj99bJGIxHWjd
	 NTg0vc08oS4dmoXz65s9qnLq65UFKacUUFm0yCWfg4EyIBec8LDZZxAYE/MnaXjN8K
	 kJRRRzfy2QY/yi33LnWYUR3yBPcfvWw7EEGsRoIa1+JSb6PqdYH3PLxmOyTDOJfY4s
	 EIy1r4jFqHPKmngPSym4sPojjchod3pvH00OwGWVUa8+OHJQyt/jOY5VkPQdmzOC+K
	 4l/nIgoyYExiA==
Message-ID: <sashiko-outbox-254141@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 06/16] clk: at91: Add peripheral clock id for OTPC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Dahl" <ada@thorsis.com>
Cc: =?utf-8?b?b3BlbiBsaXN0OkNPTU1PTiBDTEsgRlJBTUVXT1JL?= <linux-clk@vger.kernel.org>
In-Reply-To: <20261207091603.37152-7-ada@thorsis.com>
References: <20261207091603.37152-1-ada@thorsis.com>
 <20261207091603.37152-7-ada@thorsis.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 13:33:30 +0000
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: at91: sama7g5 otpc_clk lacks CLK_IGNORE_UNUSED, breaking
  old DTBs
--

commit acbacd11bfc6f678045670df737591b3c41b92fc
Author: Alexander Dahl <ada@thorsis.com>

clk: at91: Add peripheral clock id for OTPC

This commit adds the otpc_clk peripheral clock entry for SAM9X60,
SAM9X7, SAMA7D65, and SAMA7G5 PMC drivers.

[ ... ]

> diff --git a/drivers/clk/at91/sama7g5.c b/drivers/clk/at91/sama7g5.c
> index 441139fbaa8da..bface34b44d84 100644
> --- a/drivers/clk/at91/sama7g5.c
> +++ b/drivers/clk/at91/sama7g5.c
> @@ -504,6 +504,7 @@ static struct {
>  	{ .n =3D "mcan3_clk",	.p =3D PCK_PARENT_HW_MCK1, .id =3D 64, .r =3D { .=
max =3D 200000000, }, },
>  	{ .n =3D "mcan4_clk",	.p =3D PCK_PARENT_HW_MCK1, .id =3D 65, .r =3D { .=
max =3D 200000000, }, },
>  	{ .n =3D "mcan5_clk",	.p =3D PCK_PARENT_HW_MCK1, .id =3D 66, .r =3D { .=
max =3D 200000000, }, },
> +	{ .n =3D "otpc_clk",	.p =3D PCK_PARENT_HW_MCK0, .id =3D 67, },
>  	{ .n =3D "pdmc0_clk",	.p =3D PCK_PARENT_HW_MCK1, .id =3D 68, .r =3D { .=
max =3D 200000000, }, },
>  	{ .n =3D "pdmc1_clk",	.p =3D PCK_PARENT_HW_MCK1, .id =3D 69, .r =3D { .=
max =3D 200000000, }, },
>  	{ .n =3D "pit64b0_clk",	.p =3D PCK_PARENT_HW_MCK1, .id =3D 70, },

[Severity: Medium]
Can registering otpc_clk without CLK_IGNORE_UNUSED break SAMA7G5 systems
booting with existing DTBs?

sama7g5_pmc_setup() hardcodes flags =3D 0 when registering
sama7g5_periphck[].  Existing SAMA7G5 DTBs define the otpc node without
a clocks property, as does sama7g5.dtsi until commit "ARM: dts:
microchip: sama7g5: Add OTPC clocks".

Even after commit "nvmem: microchip-otpc: Enable necessary clocks",
devm_clk_bulk_get_all_enabled() returns 0 without claiming otpc_clk when
no clocks property is present.  clk_disable_unused() then gates off the
bootloader-enabled clock, breaking later reads via mchp_otpc_read().

Adding a flags field to sama7g5_periphck[] and setting CLK_IGNORE_UNUSED
on otpc_clk would preserve compatibility with existing DTBs and avoid
breaking bisection before the DTS update.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207091603.3715=
2-1-ada@thorsis.com?part=3D6
