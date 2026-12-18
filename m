Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797636889;
	b=RYcSdEAIB+Kc45XlewObAyb7kTc8qKVZ3Zi8lvLFUNEwO8djEQk0aNBjy+gkMbab4FV2
	 E03GMFToW8kbZIAqYKPF8JreSGn32WMdUGsFM0drk5I0RK3LRGFeoRTmhO31mZiiXH2+3
	 os9KB2ebAhH1YYrS7dTLEXKJkjOfFW9i7jtxUliQ7VVAkmR5RFuz8A5hyT0aEc0kOReRr
	 NUz7Ynn9BPXORe6fEx/vrCB7sP3ejPxmsi16LBq7+DsL8n8Gt8HPdZW+CrsN/NGsPFyiK
	 6gbCRTbuhtkpwURxFiKc7K69pNppzzrQdXi/2jiImDA/L+L46keyIZ6JlghfPcchxaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797636889;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0YTcPKf3oxXhMy1AcyCYtuSWVqtbTYlmiU07SGSPL3o=;
	b=DSMm1GcXPGZXjlkROb2HvGORwjUTuRWCSefwEhyiLa/Wje6pkNhe6g8/CcbdxIaRNEjA
	 fa/jMd8Hin79cgEtglNZPCNLfty6zCmfeX3FSCZP6uFYtAr7RTK5y6lofCpxyenYQMgzA
	 8b0PqGV01Z9gLimWLtLx2wWrZXLKpl/ELsat59Y958JHU8I2mLGjnYIZA/lpDfPWTVcEu
	 XEYhZyuClCtsnUBVUSA2kYfahwJOXetAomapEVGR3tJpdEo357g4SP0aCZGkoGVcEdskE
	 2QA2764I9/02GKHM3aIxIkioHWzScONpvanajS22IwakcuSD8TbiGRmveJ2hCEOZ3WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EvYbTKu3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94161606A32D;
	Fri, 18 Dec 2026 23:34:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EvYbTKu3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD2DB1F000DA;
	Fri, 18 Dec 2026 23:34:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797636889;
	bh=0YTcPKf3oxXhMy1AcyCYtuSWVqtbTYlmiU07SGSPL3o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EvYbTKu3vdiYwzYWnL1oMX3ceRyOB5TD+VgeuvbOcI9ivLDsv9CghbD1xg9Lonn1U
	 YxMXd0K01Qg+AYIKxKWCHhscKw3P9+uQ9fzHh/ZkkmBGSa00BArhS7ZZizrKH++MdY
	 J/sgoE+/MhAr8PiLypATcD/o+QcTlOUGF+InoVLi0XslBhPO4NYIGzCeKfsciUfLOZ
	 HoXi0O8aMq+DqOYdJhGYDQ1sXNVm/TFTswVRMRSOveMXzFvFc3wH2mBBbGUS5utZxu
	 fW0nfkErhy41Zye9HO5wKcK1YoEmjAffuW34E5a5nEUoYdGKWHVaFtHdgrmG3pb3UW
	 2jJH+a9ifwf2g==
Message-ID: <sashiko-outbox-278807@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 58/70] arm64: dts: qcom: apq8096sg-db820c: raise the
 GPU rail limit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-58-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-58-34de6f321794@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 23:34:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: commit message misstates inherited VDD_GFX and
  Xiaomi limits
--

commit 0adfe8a3d207ae1526a75fa80ceeb0c9f3283d70
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

arm64: dts: qcom: apq8096sg-db820c: raise the GPU rail limit

This commit raises the vdd_gfx regulator-max-microvolt limit to 1065 mV in
apq8096sg-db820c.dts.

> The SG variant inherits the 1015 mV VDD_GFX limit of the APQ8096 board,
> but the MSM8996 Pro GPU is characterized up to 1065 mV for its 652.8 MHz
> corner, the limit the vendor DT uses for that SoC. Once the GFX CPR
> scales the rail, the top corner can ask for more than the regulator
> allows.
>
> Raise the limit to 1065 mV, as the Xiaomi MSM8996 Pro boards already do.

[Severity: Low]
Is the commit message accurate for the tree state at this commit?

At this point in the series, arch/arm64/boot/dts/qcom/apq8096-db820c.dtsi
fixes vdd_gfx at 980 mV (both regulator-min-microvolt and
regulator-max-microvolt are 980000), not 1015 mV.

Similarly, only msm8996pro-xiaomi-scorpio.dts overrides vdd_gfx to
1065000 uV here; msm8996pro-xiaomi-natrium.dts still inherits 1015000 uV
from msm8996-xiaomi-common.dtsi.

Both descriptions only hold after the following patch, commit "arm64: dts:
qcom: msm8996: Add and wire the GFX CPR3 node", so either the commit
message could match the current tree state or the patch could be ordered
after that commit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D58
