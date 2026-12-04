Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796404804;
	b=ao3J0XrK+PytIoyo/nRJ1OXtYj22BqELgnIimBJ/qWWcUP1xWD7O2ABbp/0F5MPi3sAi
	 Rt+QKcb/nPpLUaockYnCTZkrywMsRL7Zv/8EqzXebc+EErGAwAMM7zk3VaJrDDHEqpO9G
	 l4sifFL41BerpWRlqt0yDrR7Usmm40iKaYoOVPil3nOpNsVBtuF+ISDJCRNKU9mj8A5vc
	 wImUpJY72ApZQ7ZP73Npmko58axnbLuGaAZqDRGzevnaAykMnX+DCs6PCoDB20kBsm2nn
	 TwTulgqSWdBeFF3MCNPJWLhkYrOMbVsEV1oRpJiXf5Byz8rpem+M8/doPMf3W7M93Fw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=3OuBKJJLnv7kGjXXLm+Cz2nK7nCE+EfplO0oRWFRmr0=;
	b=goG0uxHJK8U0bwwqoEK3xzNmUjIJUPajoSI+glta5SMkBlTOhOoZx15a0Txmf+KQ/olG
	 vxA1DnCgX/n+NL7EURAL4KcIGGkU0oaXXtnMz4VowLFtuAutZ92gdefTArXgjlgdtkRyN
	 qw+CHED9zo+r/GC7uhXd2lLKTbrkybLoz3HfHz8vwJ8gsCMjPbMlcTleROj0npEg4N+sp
	 MBFDqtn6lBZpswvgDYJyC+uCtYVP09yFGamKEjW/MNLSbd6B4Hww2q0HaOUuD6Ib2Zsy5
	 dzMZgoLxCIZgyw+Jx/PVd9cMq30a+QeNU+X9avaXVHkHvR7afSKcAsiyYI3MTkLSHlQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PcFHP9CW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79B80606A338
	for <linux-clk@vger.kernel.org>; Fri,  4 Dec 2026 17:20:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79B80606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PcFHP9CW
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so1233055a12.0
        for <linux-clk@vger.kernel.org>; Fri, 04 Dec 2026 09:20:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796404802; cv=none;
        d=google.com; s=arc-20260327;
        b=LIMwOQH+7tMf1p8BJ++UyukaSPrv90NwHUOtwmZhaTb4Ywhana2TFUuOTEPmCcYNL4
         CEUlL/2dWsTGeJrkMJ/9oh1BO8Z3smliZ5GGxIuH89dnnggcosHqcQAHgkoCgJB20/Zc
         PAyUu/y/OXPW2eyXRIQZ4XGY0/wMU8g/q/aSVSqmYYrbtRDTNmv/9LvRNRWRKh5upZDk
         nt00niaCzsNrgNv+pwFk346/0Za3Cl8PtuBCiXB9ra4mWxM8mCa7zQNjltYNgVM0ZLPn
         UnL47qWC0/EI15mRQ7CBm1X0DUC9M9BdOE//2HgR/eA+LMJDt/TqAin9TfBMef6ata7l
         SNEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3OuBKJJLnv7kGjXXLm+Cz2nK7nCE+EfplO0oRWFRmr0=;
        fh=kYa6RyApT+LOL+DxpXS33Osfoe4rGw+F2Var+4I7ugk=;
        b=hB++XMWc8deXI1vvdWjyNHL6vdnjmawllxumUIjh8Oa7wRpL5s+ZrUc4m6jPcfq+ju
         r6BWDVPXPkEOcBUcfZBPJdxbnadmpLv0go6BiBLtCj5EY5LDe/lhmcEjgcDaFU0g1tLI
         ldSimmfeUhV1SM9cUTq7Vb0SlFTxQGRTC8GgAlFYKZZjD9BkMUS/lamKj9pk1OiiTs0L
         hupJFTCjKgGKGqrNb8lO5dlBWSfEat2bFlYTV5MZkaQsUjOu3R7MRpWgnKMrWU48gZXk
         lXpIW33SmJvlF5HSszDqZOGA0I0ycAo7DImnT4JRqvLUDlSqvn3Hj9ilZC1BcqFO+r16
         BItg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796404802; x=1797009602; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3OuBKJJLnv7kGjXXLm+Cz2nK7nCE+EfplO0oRWFRmr0=;
        b=PcFHP9CWj2NP1iKplgqqmg6tdWOuhxKkvccsQZPVt2flZld7n5DWcViqYpyVx67r6i
         QxDqZqhhj8AKJfh5T3K1z88nCHAEJkW37wkZJXrDof9X2jXfIQJZIo8XvxJ/gOSeSDcv
         ZssTFaxURjJf9IHXkBdAvEQd/wqCfazufCv7ynwOI6kwOQCK5Ds4/LJrRtn7dl2YGP8M
         RzEkjVxh0snsA4IZZGGusN98hePbmo0qDnB/ZnuOm5Zn4A2UfvojXtKva+P6eqfnDbQl
         wj1E9nkl59NWdGiYoKC2NYp2i8ge9W84CSv1p6uYHzV/tg1lo7IpwQa07P7775GjlEv8
         lVMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796404802; x=1797009602;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3OuBKJJLnv7kGjXXLm+Cz2nK7nCE+EfplO0oRWFRmr0=;
        b=ERvEE7PtpXHEWydnb8G6//kaG8i7x21+jpMutSIi77mqPgXm62BnjRB8scD7xPIfzv
         CpKrePCbVj8Y/1oGtoXDPnIgHEItWdbs+lUzs8IOcmnHcOASvKKlxbLCDvuoW3TStS8A
         509Z0HMCShsZyEnnKsx55wiv2ZPGLIi44dVbkBSTxYhkLD3Vq0Aj1zPx8sx9z2wHUib4
         fi43VbsW/y9+/HqQvFBpE7GmCIym9VnIY6tyPDTzNzqSwWc7Xfr+UQu8QMgAcDR+7yTj
         yDFWCEWPlfVctJKYPgNb9Vd6VgIn6k3XTb+EdYlcJakKdCR1UdOjM+Lokt+EyXMxJv2j
         pEMg==
X-Forwarded-Encrypted: i=1; AL+hErEChsaYSYWkoweYpim0s8v9fXSIneyyi4vhXAv8yUVD2cJyarSfjyXbDRug7mTYNFKN3isbIOs0qyA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8sIdwI4HNRlEqdQn+tzXUZPnuL48ekIauIeTeCtf0lZfX0Gvna
	EaBTslG3kIPzyt7pAMTxhR/glEj+Hc17Xsvtu3cWAtOtRwmfx51mXEODPuMUAfZg4bbfjyBmO4M
	qEaFm975EOabOH+/4V2dvA0jsRvJRYekjwp1aRGKEoQ==
X-Gm-Gg: AZFdTZfseBsj2Vd5WdzfDyYOxxDDegCcoUo6Dae7qWYb2Q4zx+yevDGs6tM3i9zG+ej
	BoRpTGvqG32nODaHEVee59X7P6gcLeVF1CkJvAHAudSqBuAArpp5O254D+KjDNTY+itB8zU6Dlj
	keOPJ4FXdZl2k+rx6Iic/rz978L9/C/l5aJaQLOIIYpCV+zDA2hvfCpEAUd2N2zx6rsySlJCOLD
	pHoJsQYtFL0h+22a+iI4MdrCsu6yUzvV7fGx8QqqJZTP50Gr4++4LzGXoe6BCX9VBuP/VRRgkP5
	u0MCbeHNQK1rMQseQX1k+sdMS+VN++vg8tQmG2LxyKfzXSWZU4/790QVAxMzPg2K/5WwPoB/nN4
	P1Dhw0SDbXUF5lNS3aPt/6L8ZpgX3pG/EAgDtaFjSu9UcRE3Gx3jU/hdHNhjXOBmLibHGgpda
X-Received: by 2002:a05:6402:5d2:b0:6bb:db98:d963 with SMTP id
 4fb4d7f45d1cf-6bcc135670emr1763122a12.7.1796404801861; Fri, 04 Dec 2026
 09:20:01 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CGME20261203145336epcas5p15df887955fa75c8fa2d41fc0790703e2@epcas5p1.samsung.com>
 <20261203151046.1562399-1-raghav.s@samsung.com> <20261203151046.1562399-10-raghav.s@samsung.com>
In-Reply-To: <20261203151046.1562399-10-raghav.s@samsung.com>
From: Peter Griffin <peter.griffin@linaro.org>
Date: Fri, 4 Dec 2026 17:19:49 +0000
X-Gm-Features: Aa3M54qIf3opMFUC4rRDRHP3-Ml8ORH5OAmPCN9xbzyzS2Cg7yE2FM6VlA-Qf4I
Message-ID: <CADrjBPpt+LngE_8VKbHHeGuDi9wQB7tBBfVc7bbUHos=j8fh1w@mail.gmail.com>
Subject: Re: [PATCH v4 09/14] clk: samsung: exynos8855: add block hsi clock support
To: Raghav Sharma <raghav.s@samsung.com>
Cc: krzk@kernel.org, s.nawrocki@samsung.com, cw00.choi@samsung.com, 
	alim.akhtar@samsung.com, sboyd@kernel.org, bmasney+clk@redhat.com, 
	jbrunet+clk@baylibre.com, robh@kernel.org, conor+dt@kernel.org, 
	linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, is.gandhi@samsung.com, ts.amit@samsung.com, 
	pokala.reddy@samsung.com
Content-Type: text/plain; charset="UTF-8"

Hi Raghav,

On Thu, 3 Dec 2026 at 15:12, Raghav Sharma <raghav.s@samsung.com> wrote:
>
> Register compatible and cmu_info data to support clocks.
> CMU_HSI, this provides clocks for HSI
>
> Co-developed-by: Alim Akhtar <alim.akhtar@samsung.com>
> Signed-off-by: Alim Akhtar <alim.akhtar@samsung.com>
> Signed-off-by: Raghav Sharma <raghav.s@samsung.com>
> ---
[..]

> +static const struct samsung_gate_clock hsi_gate_clks[] __initconst = {
> +       GATE(CLK_GOUT_HSI_CMU_HSI_PCLK, "gout_hsi_cmu_hsi_pclk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_CMU_HSI_IPCLKPORT_PCLK,
> +            21, 0, 0),

This patch doesn't seem to follow consistent name mangling. The above
gate looks consistent with gs101,  in that "ipclkport" was dropped
from CLK_GOUT_HSI_CMU_HSI_PCLK and gout_hsi_cmu_hsi_pclk.

> +       GATE(CLK_GOUT_HSI_SYSREG_HSI_PCLK, "gout_hsi_sysreg_hsi_pclk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_SYSREG_HSI_IPCLKPORT_PCLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_UFS_EMBD_ACLK_HSI, "gout_ufs_embd_aclk_hsi",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_UFS_EMBD_IPCLKPORT_I_ACLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_D_TZPC_HSI_IPCLKPORT_PCLK,
> +            "gout_hsi_d_tzpc_hsi_ipclkport_pclk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_D_TZPC_HSI_IPCLKPORT_PCLK,
> +            21, 0, 0),

However, "ipclkport" is present here and in many of the other gates.
Can you please make the name mangling consistent throughout the
driver?

I prefer following gs101 and drop ipclkport part (leaving it only for
the register offset macro).

Thanks,

Peter.

> +       GATE(CLK_GOUT_HSI_ECU_HSI_IPCLKPORT_PCLK, "gout_hsi_ecu_hsi_ipclkport_pclk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_ECU_HSI_IPCLKPORT_PCLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_GPIO_HSI_UFS_IPCLKPORT_PCLK,
> +            "gout_hsi_gpio_hsi_ufs_ipclkport_pclk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_GPIO_HSI_UFS_IPCLKPORT_PCLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_PPMU_D_HSI_IPCLKPORT_ACLK,
> +            "gout_hsi_ppmu_d_hsi_ipclkport_aclk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_PPMU_D_HSI_IPCLKPORT_ACLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_PPMU_D_HSI_IPCLKPORT_PCLK,
> +            "gout_hsi_ppmu_d_hsi_ipclkport_pclk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_PPMU_D_HSI_IPCLKPORT_PCLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_S2MPU_S0_HSI_IPCLKPORT_CLK,
> +            "gout_hsi_s2mpu_s0_hsi_ipclkport_clk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_S2MPU_S0_HSI_IPCLKPORT_CLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_S2MPU_S0_PMMU0_HSI_IPCLKPORT_CLK,
> +            "gout_hsi_s2mpu_s0_pmmu0_hsi_ipclkport_clk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_S2MPU_S0_PMMU0_HSI_IPCLKPORT_CLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_S2PC_HSI_IPCLKPORT_PCLK, "gout_hsi_s2pc_hsi_ipclkport_pclk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_S2PC_HSI_IPCLKPORT_PCLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_SPC_HSI_IPCLKPORT_PCLK, "gout_hsi_spc_hsi_ipclkport_pclk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_SPC_HSI_IPCLKPORT_PCLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_UFS_EMBD_IPCLKPORT_I_FMP_CLK,
> +            "gout_hsi_ufs_embd_ipclkport_i_fmp_clk",
> +            "mout_clkcmu_hsi_noc_user",
> +            CLK_CON_GAT_BLK_HSI_UID_UFS_EMBD_IPCLKPORT_I_FMP_CLK,
> +            21, 0, 0),
> +       GATE(CLK_GOUT_HSI_UFS_EMBD_UNIPRO_HSI, "gout_ufs_embd_unipro_hsi",
> +            "mout_clkcmu_hsi_ufs_embd_user",
> +            CLK_CON_GAT_BLK_HSI_UID_UFS_EMBD_IPCLKPORT_I_CLK_UNIPRO,
> +            21, 0, 0),
> +};
> +
> +static const struct samsung_cmu_info hsi_cmu_info __initconst = {
> +       .mux_clks               = hsi_mux_clks,
> +       .nr_mux_clks            = ARRAY_SIZE(hsi_mux_clks),
> +       .gate_clks              = hsi_gate_clks,
> +       .nr_gate_clks           = ARRAY_SIZE(hsi_gate_clks),
> +       .nr_clk_ids             = CLKS_NR_HSI,
> +       .clk_regs               = hsi_clk_regs,
> +       .nr_clk_regs            = ARRAY_SIZE(hsi_clk_regs),
> +       .sysreg_clk_regs        = dcrg_memclk_sysreg,
> +       .nr_sysreg_clk_regs     = ARRAY_SIZE(dcrg_memclk_sysreg),
> +       .clk_name               = "bus",
> +       .auto_clock_gate        = true,
> +       .gate_dbg_offset        = EXYNOS8855_HSI_GATE_DBG_OFFSET,
> +       .option_offset          = CMU_HSI_CONTROLLER_OPTION0_CMU_CTRL,
> +       .drcg_offset            = EXYNOS8855_DRCG_EN_OFFSET,
> +       .memclk_offset          = EXYNOS8855_MEMCLK_OFFSET,
> +};
> +
>  static int __init exynos8855_cmu_probe(struct platform_device *pdev)
>  {
>         const struct samsung_cmu_info *info;
> @@ -2344,6 +2516,9 @@ static int __init exynos8855_cmu_probe(struct platform_device *pdev)
>
>  static const struct of_device_id exynos8855_cmu_of_match[] = {
>         {
> +               .compatible = "samsung,exynos8855-cmu-hsi",
> +               .data = &hsi_cmu_info,
> +       }, {
>                 .compatible = "samsung,exynos8855-cmu-peric",
>                 .data = &peric_cmu_info
>         }, {
> --
> 2.34.1
>
