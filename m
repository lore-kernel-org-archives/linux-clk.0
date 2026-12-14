Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797235096;
	b=4j6LjplpsE4ctxCfQb6DZ5DY9mI6aDp/WG3ORC+5SKDMdLXCFp2TUFG4F69tHHADcEc2
	 IgVn6jgetBaEcpz+5xk7mKqvLEkxaqAG6eNxaNEaUjmU6Ju6Q8dPg47QIY2gCUFJINMTs
	 EfNvUbK5id9U1vKZx6k0H71qY0zIl+DSujiju5SwRAzNHtR5xc38qsDLZI50yy5gtr4Cl
	 04GXglLLGir5comwbd+Z8f01e7Wd4KBsohObcNBxk9YtLfKrOVVfKP+lXS8xlKYZDIGEV
	 pUobUilliBniqYWHwR63VE9KzPrbpubnnjCbGtMP6jxAt2SpUvclrFWXw6biRTG2/qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235096;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8bhsJ3ZH79G8qROWhdJUutCtmsgciWIoqolPYwpns/w=;
	b=LzIB6DE3ZuRu+63kOYW24L0Pf/q6D5e08Frpib/O0MrFjEuCCLJvn/VOcxrIvsW4jJKl
	 ehqVOdU36OJPHAfqRqxJnD0Z2am2r/Rra76C/tSIaMqpcdO5vhL0YueCi24zhYAg4/39y
	 ECPzJ3kdQcP+vMs+0E9Hwu63TBKT2K2wbFtgqVq2ubh5xbJORYA5P34DdFOW1KNkV9oUr
	 NEM8YQRzsx50lv+pEC8uyD0COwkGrs4l4uPeFVdikC6vT7bL05Vxzht+YYpi+AkcbzGWx
	 OXTvKazwDuafyvs+41aJwR8hy3EUM5IVapcy6zl5mCP40+hNDO87e+aG19yY7vB5u5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wf47H+Hx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6046606A31D
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 07:58:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wf47H+Hx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 402251F00936;
	Mon, 14 Dec 2026 07:58:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797235096;
	bh=8bhsJ3ZH79G8qROWhdJUutCtmsgciWIoqolPYwpns/w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Wf47H+HxcC7n0LIZyGAkjZiazRiMGIEXeQMeCH14+NXTtqCIw8UPPMPhtZqEqU3J+
	 cLTR7I3Su8yovNrI2YCQHlrcr9Dsv1gWyd9pAoNF6Kl4ic+zBDsLZnsf6HakPWpO4Q
	 7JsjO5om4W0zWzDsGUNeolFxAJQG5+8iwM0sOlc3BbiAw5FusnNvhP7CgWtTd1UDM7
	 iHh6MdFWdLL2RtR++bFrtQLNK63CSI1ui7EUQv4zFhSBFOuRIgSfq2wEdgOz81eKM1
	 gN90x+ZGBb40Mdwm9Fg/bWecjeCyeC3E5RLHeMsZXQuFM7oSaP6JgOKYwO8Xo+/5YW
	 VX7xVqozHt45A==
Message-ID: <sashiko-outbox-268048@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] clk: samsung: exynos850: keep APM RTC PCLK always on
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QWRpbCBIw7xzcmV2IFRlcGU=?= <tadilhusrev@gmail.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261214-clk-exynos850-rtc-pclk-v1-1-fe2c5f437a2e@gmail.com>
References: <20261214-clk-exynos850-rtc-pclk-v1-1-fe2c5f437a2e@gmail.com>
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
Date: Mon, 14 Dec 2026 07:58:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: samsung: exynos850: missing Fixes trailer for
  CLK_GOUT_RTC_PCLK fix
--

commit deb487735d3d77c8c9d6e9a266133e93071cd95a
Author: Adil H=C3=BCsrev Tepe <tadilhusrev@gmail.com>

> clk: samsung: exynos850: keep APM RTC PCLK always on
>
> The APM (ACPM) firmware on Exynos850 reads the RTC tick counter (RTC
> CURTICCNT) over APB in its handler for coprocessor MIF requests, i.e.
> whenever WLBT, GNSS, CP or CHUB power up. The s3c-rtc driver gates
> gout_rtc_pclk after probe, and with the gate off that APB read never
> completes: the Cortex-M in the APM stalls without a fault and the SoC is
> warm-reset about one second later by the APM watchdog. The firmware is a
> consumer the kernel cannot see.
>
> Mark the clock CLK_IS_CRITICAL, as is already done for the APM I3C PCLK
> and the APM PMU ALIVE PCLK.
>
> Signed-off-by: Adil H=C3=BCsrev Tepe <tadilhusrev@gmail.com>

[Severity: Low]
This fixes a SoC warm reset when gout_rtc_pclk is gated after probe.
Should this include:

  Fixes: 579839a918d7 ("clk: samsung: exynos850: Implement CMU_APM domain")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-clk-exynos=
850-rtc-pclk-v1-1-fe2c5f437a2e@gmail.com?part=3D1
