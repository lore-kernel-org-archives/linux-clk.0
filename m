Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797920216;
	b=p4ZlXtOSXzY8gdnKsqZxOf1E+/S5gmWQPnfT7p0AE4FI+EFRJcjiJihyTEOPX5027ner
	 iVN71vNkK17NzEvbLupb2Ku3U0jYY5yXnCX1wKFjAOpm6nYTosZFZXgz9KG8aPVLP1H1D
	 PSWPwgy95cm7iTCQ7LyZK0635fm8ayJ+8qif8a53iiv6Fv3NHpDB8lnV6vnzuqpF3jiBO
	 8lTTD3LrMsB0I0ACL7/5u5+IUrQfBmW+slEonZCikN21X5Errt71X7dM7VeZCAjjvyt4B
	 Z6AQBp21yofxOUKqGlxUQdV2vSP59uwT8ctcU19UWmON1/BkXj8w38oQs6D+grilROw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797920216;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=X4QAm/XQ3WbZs2SZrYrGO+lxqSULswmdTN/PGLHnls0=;
	b=48GmBGqfP8SAV+zVizVswz3H5MTdSylokYPGL1cYxSasptuvgcQk9uMlOJdjLGeoC4fr
	 1FSRa7ddrl9Ju1Rwqg4SFo7+iVztupOa+Zsv+ueOxR/olJ85kc0TI6WX3AZFmH4HNZpGS
	 UbSS2GWTq29TzAQC3mgCU1kfKgzUS0Fo59Nbo5zRGlEtEyxSk8U9Sa6Y5U2oIriXwaMfR
	 Z4J6PYVtBomZPEfWQ9xobqrzfrGZwhL9xqid67bTgUHzt62cDwcr2LYbw3GagIR0cLbQ1
	 jBdYWHwrDFxU1h/dFxtGkyoBNA8GalciRf4zyr4A/7lKrU/SUfr2+MeSG3CN4kDKe3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XMsahWap;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD84B606A31A;
	Tue, 22 Dec 2026 06:16:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XMsahWap
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F33791F000D9;
	Tue, 22 Dec 2026 06:16:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797920216;
	bh=X4QAm/XQ3WbZs2SZrYrGO+lxqSULswmdTN/PGLHnls0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XMsahWapOeduceElCElm/IoRSuOh+Gma5ObWxuZ9Xy9XFEXi1w6byN6Jqq3Pa9zUR
	 mplJ5BXp1fDJdfywoUe2/v3hX7J+JbRlbYQkTOYtgnJPKicFK4/Jdqi1pTgC35JhXV
	 uYZxFZgXkSkmA2tNJXF6G8K5/nmbFcgenXAl2WoYzqTxTt3DFSCUbX+iJF0mLJ6+gK
	 +VzsjCxlvRoRtcJBBHw58qUCZKeNLxtGPx9Y8X8uUn8u/fMN/ibZC+KCXiEcODiw4P
	 OrvzfEvsxbL/TD2vFDuFPl5jFQ+dU1bzpRpbJ9NwZBAo7htPfmCc/z3NQqgX2zSKJF
	 aBz1pENE6Y6Qw==
Message-ID: <sashiko-outbox-283834@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 01/14] dt-bindings: clock: qcom: Add PDM GP_MN clock
 divider
Reply-To: sashiko-reviews@lists.linux.dev
To: "Taniya Das" <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, devicetree@vger.kernel.org, linux-gpio@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261221-b4-pdm_clk_gp_mnd_v2-v4-1-48b583f54dd6@oss.qualcomm.com>
References: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
 <20261221-b4-pdm_clk_gp_mnd_v2-v4-1-48b583f54dd6@oss.qualcomm.com>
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
Date: Tue, 22 Dec 2026 06:16:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: clock: qcom: GP_MN binding says D counted over 2^13
  instead of N
--

commit 3ab48ed316889a12d7b94b9cd52b960419f9c682
Author: Taniya Das <taniya.das@oss.qualcomm.com>

dt-bindings: clock: qcom: Add PDM GP_MN clock divider

This commit adds the Device Tree binding schema for the Qualcomm Peripheral
Web's PDM GP_MN fractional clock divider.

> diff --git a/Documentation/devicetree/bindings/clock/qcom,sc7280-gp-mnd.y=
aml b/Documentation/devicetree/bindings/clock/qcom,sc7280-gp-mnd.yaml
> new file mode 100644
> index 0000000000000..500be1f6609b5
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/clock/qcom,sc7280-gp-mnd.yaml
> @@ -0,0 +1,96 @@

[ ... ]

> +  For every N input clock cycles the GP_MN produces M output clock
> +  cycles. D is the number of native clock cycles in which the GP_MN
> +  output is low, counted over 2^13 native clock cycles.
> +
> +  Hardware constraints:
> +
> +    M <=3D 511
> +    N <=3D 8191
> +    N > 2 * M
> +    M < D < (N - M)

[Severity: Low]
Should this say D is counted over N native clock cycles rather than 2^13?

The constraints right below bound D to M < D < (N - M) with N <=3D 8191,
which centers a 50% duty cycle at N / 2.  Later in this series, commit
"clk: qcom: Add a driver for PDM GP_MN fractional clock divider" also
treats D as the low-phase cycle count over the period N.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-pdm_clk=
_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com?part=3D1
