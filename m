Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=106.10.244.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797449586;
	b=Sa0QT23mZ2VQ9vPYd5FDXOIN52h21BL7d2DdK/LyFsHQMr2uq4gfeWFCYVhAze14btiC
	 NyTTHjbapHYqQTMlNXGH9Q9MtnzanNr1X1z9dS3RLk/jKEiqwZORONTyOP55J3wCQd4yI
	 Y618ELj472ds7i9+CwB0V3m6zPSLo64b3diD2gPmlIoHtF6ZjImtXHMsWvNdIBttP3KLN
	 bMRYPd0WWfkFaryFXKp+n5Vo1UimG5rEcxEJsu2+T0d/SBs3CmvXmhYJC7n+bvAaJNo4j
	 1RXzxcjHDppQu9fsSUQ1CLkF/VmlYQGTSuLoETEZ6KSv+K+Z2dMrhCl7iWCALR0nN3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449586;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0FamT5kEwTeC0et8XVnNf6QsZ0khoDPbiSDQ5tOXNAI=;
	b=ESG8jodLXllloA/9Q9WPCAFprGB2+H3GG/hMW9YltqV+gYQbtiUxZkcmpCYaHZ3YQX46
	 8NCOiyG+RdS8icQt3ulYRFhDrbeBn9bQ9doLGDjWfUxl+qgvLTXr98zHudXx8LmAGJ+rA
	 iynv8HgDwhEB5k0mzFA/XSmFq4HUCY0OF7Pt6zzdhpuZEWgGNGRMJt+O8jlGAdCQ5AQRu
	 qhhNEsN+mPPTfnIwLQjE+yeVF5Ro5mkfYgMqYoz1AqTAjW59/GYCdi7fQ9cq1I92fsitb
	 nBNj77uGPwi/1lLADt9rSSY2c519Fa1klzj1ihRv+T4OqnSWjbHxLkX930EFR1RXWew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=FhpQ8Gwx;
	arc=none smtp.remote-ip=106.10.244.38
Received: from sonic311-21.consmr.mail.sg3.yahoo.com (sonic311-21.consmr.mail.sg3.yahoo.com [106.10.244.38])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30736606A322
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 19:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30736606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=FhpQ8Gwx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797449584; bh=0FamT5kEwTeC0et8XVnNf6QsZ0khoDPbiSDQ5tOXNAI=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From:Subject:Reply-To:Content-Type;
 b=FhpQ8Gwx9Vx1Yxd8SObF26yTbyxIBCGC9FCX6/mq20/hbdPBede/8fMzUcerE8VhR7D5Uiyxzm/
 EvoZW9GqYK+TCxUWODuOeaBP3TMQQfhVeDiizwVy/anCnLDP7aG0Tl06ls970GNdBXolFu+0bhx1U
 bGPZXBm5WDzVRJhm429Kc8jsTSLul9bPFEocR/f3eyRQgk8jm+xYrSC/T8C/XBfxnMiCYm1HrfBNL
 i/yLfmsuNRYKPTfOUBr6NaQ28sOcN0hcE6Uin8YAKd0kbYlWP16/eVj0TG1xdmyKZGiqRGxsEfwrw
 Fob6OXZg1o7LdEarBN7HBTrILLkpCWgEHB6Q==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797449584; bh=dzpEkc8MHd73/QZo7WGS72AYMYhwbWvvHYKEV3Cb0uI=;
 h=X-Sonic-MF:From:To:Subject:Date:From:Subject; b=L7GFLz+KepIk97njpnlLfQqaifq
 fgKhoDTLl5IOzQ/WFzzQi50DdBbkSkL03GBR/YRLIyvqG0jnI9aPGjfp0tPlcV2FQICutAVdSUxY8
 HTem2+AS9+U0HLazxrH6H322X3taoGzgVSLaBggDutRLA2KGkgbVArwf2ni5k4iw888WuCyOl+J5J
 C4UPoooIWxsqFPTtH9Q/ILpjKwqjAqEZEGd4e5ThkKIGKxlUADVykG3ZNe+UbfV6EZ801/4MxENWP
 BxBowREWaf/pZ1wzlkSvc8NSbelGnYeHEpk21rp75xK1EXGhRmKjTatJlDdB4cBex403mUrH48jfw
 GRn3/5g==
X-YMail-OSG: RfERQlsVM1nSPlZFyNfsQL0TBNp3zOsEkgmWpBkH0yu_emYAm161mAFSdYknJRt
 5qOgP62FQ9._iWoBb8kPT.j2iJYzwQ7qfdvgGw27pbPzlPsQqeQZ0Y6.0s7FSd2Xc.Vz7fMNSqd9
 DWs_fY2gQTY.doHzquG6QgqYIDE0FTRZYaB0H0tgppEquubYFrDrUCN0oHqAuEQceLa_eZa3CSa.
 IAVMw8UQHt0WeypMmNK68529RmeiilHPihC.8QqbUD4_us0OEas.I5RhHlh7hgewgQcrIodVDHN2
 93iiY9ebEE7iDYi7tOpOfYmD0pAgVnK.nJNmq9C00MD1_A2pWNXgHy11FB45EXfRCRnXCau0IuF4
 b_LaHJjGIXG9CNp9Spa8euBFrmdyRtT.q_asg7MByAhqOM9PrG2gK9HMeCkk88VC7xczSvLtvOba
 ue3UkG.PIBN60RgdWgLLUuMDhmba86gSK3H5FrZRrydLWHjnc_yYizeqMAmfNpl6eHbDpeaRE3mN
 UTqwsK53D7NMnSO9gF_oUBFfckR7zMLVhnQHa9heSgFRTIGfo51b4VWqp.OeVTnfjJBJFVLzlwqd
 MMlK6MvwzN1Lrx6nmsMKIBIVkiqRmkQKxZaO40HGhZKYgAslfXhd6UDj_LirycygmAJPwHZzBndi
 d4sWyDbGyXbFEUJzONlW5rsqnCN4jsPb_EApRpwKTtXWREG.91LJ8ylGrGGuK8G.YECHETuetmRR
 UQNLjrSvBIShLuYgwe.EHwmP9bUHU2RSwELI98brFBtr5pelhL5DxIbNMkz0p0yTMMc32Rt5dPqq
 QYnNpCQlQNJKxzJHBPx9GPjvEuGxUFkd3wSHxdrW.nLiRRhDFXeX1DDBfzzWhJuNuxf0fNJXqOCb
 So.pspyjgvfp_E9e1d4E32QMl8FwHMNFwDuILaiO5yDpDxX.j8jwxpQk9T2QPORntA9DzkGKP8wN
 9QvFGv9cHyJqEsGv8TVu5AuYkgbEVZt.rZx4bM5hLDtQeSk16VbzdZLPf7xIhtFslZK7ZbVyerc4
 OcXRY0sZNXe0NVa.rqV6RTkusaRlM9t8UFq2tJcrzwaaCn.hJsGo81tKGoLrBs69u6lENZatTRWV
 T5X_1z8nej0YCmvE3bfuMDQFvistXeN9VY7uocpbUnQIOwuJGojD0g4ZJ.Fy9GO7vYT2YzEAJPHz
 zq1qoTLIGVjqkFO5zcK_i3l.u7HJrzyp3CI.f2wv.jIZ66tRVgQ0r9T_5ihtFQ0B7bjLE6LHRgT.
 Cpck83aq2MIsjpGJAZMeLwJ5uTEumLzhGvXpCiO77qbjPKksXX1._Gl30fme54rQy15hQct2iNV7
 rzzoYrSeTMrFjwLF1zPKP4Y_6n.mgWgI20gYVB7P_VS7gkzh1TYa8ucT2iwv2_O0SwCcJMW4FLp4
 LObrWh8b7KcHwWK998KQzTzQ5LrxLxMXySxrR_i93arcACLf_2IIIzxwnzHCqRHzdQTvka976fI3
 s1632W9tu2gpJd8RZ5ea_DJTo6lH4VZjDqlUj2SEZ..BbB5UNSOPhAdAh8hU4_MDo8wQhFMqALkR
 t2ccr_3Sae1zz3Cg4BD8In1wRMafuedsjrdSaxY3_054L4R3oWaZargOL06imYBOeWjgzFQfvARY
 Heq0efH0BW3i9qWtdoxVVZMEaL6MelzyoYdFT5vq.wHSVHDfmlPVdLpi6ovP5IBnLQGxNUpHUqHH
 e8UAaRwuE8NwUIatEFLTwcVniHxDID4UEYVqMYDHNo54B9WDyzc_.6eemb1OKIrpWTV3JEg8XlHq
 qAz1uoTdXmUAx.5kSb9Bd.44fo5ufuQ1LwwZENAYBNKh8c4AM2qbyRiZ91lYr1x_zJ3LUfZx5nl4
 EGB0VRp3BIIPgRbEheXCQtB87tRuq6ZKY8Szhh5ZQ23p.3.55J64FtSwlohK_nLh2R.QJ4gyl6J_
 YLkjb.lYZahG7A984jSZxiS3lUIzLUDWL0IAJU53UDzddJb2hrgfAEQUTS698gCex7SWhTyn9PG_
 hWZN5mK3AQbHCdyWlYpDfEkur5GuGRXL0vXkz13BQ5jxtBuUW.7DM.RfxB2hGRABv.dE5eAI2mTC
 _nJC4TxLlOjMprJKDmYpvFm3EqmtBmQvMRgoj.k22qMNkIMTIKI4TF.M73FsbiLUfa60rydoTqMV
 yE5K3G12w2_EqvddqyZR3aAVO3j7DQlBDKKJXkjzzPykX2e_nzgOYajOdPPrbeQYrW3zuh4IYHfQ
 yrcoyT.wG.2WnTSllkWQkW_bOSZ0QxNlANGvbbrwdWsiPHyzXWw--
X-Sonic-MF: <venkat.yadlapati@yahoo.com>
X-Sonic-ID: 6e38801c-ba59-4c8d-b154-2fc515c418d8
Received: from sonic.gate.mail.ne1.yahoo.com by sonic311.consmr.mail.sg3.yahoo.com with HTTP; Wed, 16 Dec 2026 19:33:04 +0000
Received: by hermes--production-sg3-5ff9d6888d-5kb5h (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID f60a057e42b4ffd27c2a908b76926290;
          Wed, 16 Dec 2026 19:32:59 +0000 (UTC)
From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
To: Roman Vivchar <rva333@protonmail.com>
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	angelogioacchino.delregno@collabora.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	matthias.bgg@gmail.com,
	p.zabel@pengutronix.de,
	ehristev@kernel.org,
	chun-jie.chen@mediatek.com,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 2/4] clk: mediatek: Add MT6983 basic clock support
Date: Thu, 17 Dec 2026 01:02:52 +0530
Message-ID: <20261216193252.855398-1-venkat.yadlapati@yahoo.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <r1C4oAZOdlJxURoBFgYTWowxqaLFbq73QyXk3-KYmrvg2g2cENK74vV3LWbEQymtPW3s26YpaikfAhFtFpVdYR5OmHK0yf0oB9T-Fdr6mdM=@protonmail.com>
References: <r1C4oAZOdlJxURoBFgYTWowxqaLFbq73QyXk3-KYmrvg2g2cENK74vV3LWbEQymtPW3s26YpaikfAhFtFpVdYR5OmHK0yf0oB9T-Fdr6mdM=@protonmail.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Roman,

On Tuesday, December 15th, 2026, Roman Vivchar wrote:
> Hi,

Thanks a lot for the detailed review. v2 is out, rebased on clk-next
and with you on Cc:
https://lore.kernel.org/r/20261217-aries-clk-v2-0-139ceab08d3f@yahoo.com

>> +	PLL(CLK_APMIXED_MMPLL, "mmpll", MMPLL_CON0, MMPLL_CON3, 0xff000000,
>> +	    HAVE_RST_BAR | PLL_AO, BIT(23), 22, MMPLL_CON1, 24, 0, 0, 0,
>> +	    MMPLL_CON1, 0),
>
> Why this PLL is marked with PLL_AO?

The MediaTek kernel votes for mmpll, univpll and imgpll through a
hardware voter. I had used PLL_AO in place of that. In v2:

 - imgpll loses PLL_AO. Only muxes that Linux enables itself use it.
 - mmpll and univpll keep it, with a comment. mem_sub_sel is controlled
   by firmware and never enabled by Linux, and it can select either PLL,
   so nothing else would keep them running.

>> +	PLL(CLK_APMIXED_MPLL, "mpll", MPLL_CON0, MPLL_CON3, 0, PLL_AO, 0, 22,
>> +	    MPLL_CON1, 24, 0, 0, 0, MPLL_CON1, 0),
>> +	PLL(CLK_APMIXED_IMGPLL, "imgpll", IMGPLL_CON0, IMGPLL_CON3, 0, PLL_AO
>
> Same.

No topckgen mux uses mpll, so Linux has nothing to manage there. v2
doesn't register it.

> This SoC has no apmixed gates?

Not that I can find. The MediaTek kernel for MT6983 registers only PLLs
in apmixedsys, while MT8188 and MT8195 have the SSUSB 26 MHz enable
there.

> I don't think this needs comment in the driver. You can put Link: tag in
> the commit message for vendor driver reference.

Done in v2.

> Split to dt-bindings/{clock,reset}/mediatek,mt6983-infracfg-ao.h

Done in v2: one clock header per block, plus reset headers for
infracfg_ao and for the two ufscfg blocks.

> Remove _ck suffix in both bindings and name. The _ck in their downstream
> simply means 'clock'. Same for _rg.

Done in v2. This gives apll12_divN and tl_p1_sel. The fmem gate is gone
entirely, see below.

>> +	/* I2C bus clock, not part of the I2C binding */
>
> Should the binding allow this clock instead?

perao_iic and perao_ssusb_pclk are bus clocks of the whole I2C wrapper
and of the SSUSB APB interface, not of a single controller. As on MT8196,
v2 doesn't register them, so they stay as the bootloader left them, and
nothing is marked critical.

> Is clk26m a correct parent? If it's 250M, then it should be some PLL
> divider.

The MediaTek kernel says clk26m too, which can't be right for a 250 MHz
clock. It most likely comes from the PCIe PHY. Nothing uses PCIe on this
SoC yet, so v2 drops the PCIe gates. They can come back with PCIe support
and a correct parent.

> Is the ulposc clock defined anywhere?

Only as a fixed-clock in the board DT, which isn't part of this series.
v2 registers the 260 MHz oscillator in topckgen, as MT8188 does.

> These look identical. Consider having single disp_parents and then using
> it for disp and disp1 muxes. Same applies to other parents.

Done in v2, for all identical arrays in topckgen and vlpckgen.

> Don't abuse CLK_IS_CRITICAL for this. You can tell users to use
> clk_ignore_unused until the DT is mature, or model it as power domain,
> since mediatek driver allows to bind clocks for these.

The MM_INFRA power domain already takes mminfra_sel in the DT, so v2
just drops the flag.

v2 has no CLK_IS_CRITICAL at all:

 - As on MT8196, the bus muxes and the muxes of firmware-run blocks are
   registered without their gate.
 - The infracfg_ao gates used only by the secure world and the memory
   subsystem aren't registered.

I also booted without clk_ignore_unused, which I hadn't done before. Three
more muxes must stay on, so v2 registers them without their gate too:

 - mcu_acp_sel: turning it off hangs the SoC at once.
 - peri_hf_fmem_sel: turning it off hangs the SoC at once.
 - ap2conn_host_sel: turning it off makes the connectivity power domain's
   bus protection time out.

>> +	/* DVFS resource controller, not handled by Linux */
>
> Is it? There's dvfsrc driver, unless you mean some coprocessor (SSPM or SPM
> )
> controls it.

You're right, the comment is wrong: mtk-dvfsrc exists, and its binding
takes this clock. It doesn't support MT6983 yet, though, so nothing would
enable dvfsrc_sel. Until it does, v2 registers dvfsrc_sel without its
gate, as MT8196 does. Once MT6983 support lands in mtk-dvfsrc, it can
become a normal gate that the dvfsrc node consumes.

>> +	/* system timer (arch timer) */
>
> Are you sure about '(arch timer)' part? I think it's downstream comment,
> but systimer doesn't feed arch timer on older SoCs.

No. It came from a downstream comment, and v2 removes it.

Best regards,
Venkat
