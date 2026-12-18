Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797636178;
	b=U8Vni4m4piDZS/9dKuufx7u6DyHFz3mwFFf+7X8KFwFDrZ4wZpGTE40QUMC0T23keF4z
	 3OF5khFN+yOcku6q9kkWIaKD/r+XvXWXjDOK8lOCJMPqxpIpU/R2P//3IqkCcTCM/8S8w
	 iweLfedbZWwpYtY1fdrmmkGX8CgBT0OszNrYYIzl+SNpiK/CWzn4PwBsoWiwfKa4Loxzu
	 LaeeAVdLusiFGtgBv6ejltIGlpEKhilTa6R8Re6MDGbXLGyl3EAzNO9u1C2lW0naCboES
	 AHXGiUnIAv7xWmM3PiW/8Kd8QBEJZYsBLHEv61MfcMjQBy2cycZjK+msyo+l6WH60aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797636178;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=khrsWkkVGHN53BOuRyoXd3a0EZ3UKf5Yig0zeBLpCa4=;
	b=0aIUVEJZmBCQp5n93qGteeG0Isq/WFZQaGD09/cgwvTjx+qQ8TZerARrK/peYcIhnKlu
	 5ZfkzTDnrrSpIHIiEL1hO+tk+JPZCABVCD4UV/lY7E/66U4fGT2Lyd07MWwQdv0WDSsv1
	 SZasrnynWh5crS3Iu0Z0iuwQO3cXRd6ab/yqhne7PlRd2mqvvVaAF7zJ6LtfrHZ4U3z7J
	 0LbEGiwfkDqczI+jwCBuX2LMreW8XfEgqftHJuox+nxR07cXeb5Q6PRa395TNP5r+kWlE
	 DjtKH6RzUErpWer9iRF0Rs+B3o+C4tDcLYMOgaxBBZnSVf07d/aysPDCvmSuiM5c6Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMSFx3Ze;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71A61606A32E;
	Fri, 18 Dec 2026 23:22:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMSFx3Ze
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E16831F000D9;
	Fri, 18 Dec 2026 23:22:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797636178;
	bh=khrsWkkVGHN53BOuRyoXd3a0EZ3UKf5Yig0zeBLpCa4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JMSFx3Zel5sRRQD/moAPvfjjw20s6Ze+XHqdGQkHh05KIFNvookOxqLedPgwOsanH
	 fE5WFr/Yd1MoDSH7z46mwtnJq68nIMD7n5/RTjsxjl2FAx2kxpMrepQ/DlYBGobquA
	 rhNaXQhLtYhD08+SQSqCH0JfoIwJDsDqkUv/6gL1cRxIdxWpL0m55ji6CpbrhOoxJr
	 eGeQ7+s8A1HCSt67BqOi1iXYKnJHITlq9OLe+LeDX8RkEDaFFe5fLF65J6pqW8H2kr
	 +3k+Hrt1LYhOGjGFs4A/pTXpdKaeSD9vZDuaDdWyOwEJ2gMdwGxmg/9fbR2sjjomnK
	 9UcMYbipwPo2g==
Message-ID: <sashiko-outbox-278763@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 21/70] pmdomain: qcom: cpr: Use u64 for frequency
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-21-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-21-34de6f321794@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 23:22:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] pmdomain: qcom: cpr: div64_ul() truncates u64 divisor in
  cpr_interpolate()
--

commit ff16f565e1af0b94d868c11dd6c7736ec6b64893
Author: Konrad Dybcio <konradybcio@kernel.org>

pmdomain: qcom: cpr: Use u64 for frequency

This commit converts frequency variables in the Qualcomm CPR driver from
unsigned long to u64 and updates the related divisions to avoid 32-bit
overflows above 4 GHz.

> diff --git a/drivers/pmdomain/qcom/cpr-common.c b/drivers/pmdomain/qcom/c=
pr-common.c
> index f388263bfb555..50c27d5e14d09 100644
> --- a/drivers/pmdomain/qcom/cpr-common.c
> +++ b/drivers/pmdomain/qcom/cpr-common.c

[ ... ]

> @@ -283,7 +283,7 @@ EXPORT_SYMBOL_GPL(cpr_calculate_scaling);
>  int cpr_interpolate(const struct corner *corner, int step_volt,
>  		    const struct fuse_corner_data *fdata)
>  {
> -	unsigned long f_high, f_low, f_diff;
> +	u64 f_high, f_low, f_diff;
>  	int uV_high, uV_low, uV;
>  	u64 temp, temp_limit;
>  	const struct fuse_corner *fuse, *prev_fuse;
> @@ -305,14 +305,14 @@ int cpr_interpolate(const struct corner *corner, in=
t step_volt,
>  	if (f_high <=3D f_low || uV_high <=3D uV_low || f_high <=3D corner->fre=
q)
>  		return corner->uV;
> =20
> -	temp =3D (u64)f_diff * (uV_high - uV_low);
> +	temp =3D f_diff * (uV_high - uV_low);
>  	temp =3D div64_ul(temp, f_high - f_low);

[Severity: Low]
Should this use div64_u64() instead of div64_ul()?

On 32-bit builds, div64_ul() maps to div_u64(), truncating the u64
divisor f_high - f_low to 32 bits.  This can miscalculate the
interpolated voltage, or divide by zero if f_high - f_low is a multiple
of 2^32 Hz despite the 64-bit f_high <=3D f_low check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D21
