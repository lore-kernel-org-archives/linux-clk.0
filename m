Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739216;
	b=xbcz2F01geQoYI4w9WPQO4VAu8QWA4eFZBSH4iDqRdWZ9bVVZdjz+ZAcbmfDCbtLDZHw
	 sn6mGFMOzgz+UVLF3sCxyygouvsw3mmiXpp9wmY3lFZNeuJIy2kn89OE2YfTwm4x7+aAP
	 20flpVHAMMxcAei8fIIcVoN29qWgsQoXVhTs7RWp9/2BjcRWsbu1MQCA7DEIjWSS4PUwg
	 7qRHtEN53FIspQQHmQZbr1wNZsXEIGQQD2ZP6RLBDshenriLuf1uKZyyvC1tAvWvO0oEy
	 T6fdyKk0noTppuFGbBkwvS+PXgeYYuU+OklWWELRvoRgPkMof17XstMZf7o+zFu1a1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=v5o5/icSIpUlTYOK7tAPvjRBxbmmALhnQ2O8Gp6XBCk=;
	b=K7X8j1XXTSvx9Dz815YrXd3rcQi1YJSfVIuuy3Wwl3Nr1U8ElnEiBBz4Ay/lmF3TIN5n
	 XRpu3/0ZIdc2uxBP6/i6b/gBFe6ScJVAzvsmN1oiar8VdBqJT+tzCbCiaHIbwPZs/mstn
	 FcVOu7J10mD0aABVYdpiW26SwAqdmMeuWHCLXIxKEB6wd0lYIh3xo+fJ4n4es3RlEsIO4
	 d+4zzyd9JnfgQfc+sLULsgBBVISMcrOyRuXg29/bhwvpUwc/oXPAkWXOjjPcFdv049CeQ
	 fKHVArEo0JpGzZqE+LDr2eKPx8jnOHrPM0vsKWXitrQzjPqOnGEl84e1A09QUL0SDjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vqRE5URd;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6B9C606A693
	for <linux-clk@vger.kernel.org>; Tue,  8 Dec 2026 14:13:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6B9C606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vqRE5URd
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1988892f8f.2
        for <linux-clk@vger.kernel.org>; Tue, 08 Dec 2026 06:13:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796739214; x=1797344014; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=v5o5/icSIpUlTYOK7tAPvjRBxbmmALhnQ2O8Gp6XBCk=;
        b=vqRE5URdc1x+RaJjkfhcmZHnx1VVRqmmq23HTU54zt1fwde4HnaEQOo8bDA96ZvFSh
         nR2rmLQrHirbNIvPqNuk7q4mZo0z+pV4nMG9Jp5efFQU9EAXiJQU7cKvrPxxU7oQD518
         abVCVZCJygUjC1RR/zmQDlyo4GyfrL2W0Qmss+TlfeRUaAsqYY9TojXrP/S423TXtKyD
         cFL/1bZCbcvHj4eVxKXdvVIkLwDDVPUq5v52VV52De+XqzhSyDkhKXn4CTfpcnNA8eRt
         L2xZHyTNHpWU3nVHaOqgIiH0pDug8vzQvqxZLEziJtd8Te/FiZFdhWHCD75OLn3uqAnv
         demQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796739214; x=1797344014;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v5o5/icSIpUlTYOK7tAPvjRBxbmmALhnQ2O8Gp6XBCk=;
        b=Ns98WN77AT1GBOHplDjlV3ZFLEhEcvk2dnW4/P9q1BGBRw/gphrejHrEdtRdJUS5vb
         y8uAdFEts3L0qqgPYV83krmoh64rl10ChkDpHPNiV8+ETjOVEZrH5szpSzB0B5qcJuQO
         /v1p7DKqBKDTbRG7i0Fzq9IOXFUjGreNntJS15yZujTLcfuFTYkevr1g6CvVQppydPvG
         7q92PE0/yqmc6nUhD0HpzpXSQIe2uMeANxubz1SBPHeAWqZhGZGXGot1I1/lSEucDO25
         AX+c5uWCFtGzpSDE4IVxmn39uGjV3lamKAv1ccyZdX3qKmAHJKEjacCql3PErmVN/gf3
         cixA==
X-Forwarded-Encrypted: i=1; AL+hErGbwMyB+imzJsvhJ1/aBPAsdmVSg3dfsCeOGzRCZJXViBCMd0Vz+TxPrJGn1ldFM3iT5hv4BKzAV1Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSTbA+uKjiF4WMGo2TH/ybX8wQFTP7auVMDIbe2NvSFG8ADERX
	2IArShCTst4PvroO7+TGQzXJ3bn5gSoswgPn61GCjbYA5D15QliMFsXqySTKTWWy1tg=
X-Gm-Gg: AZFdTZc76TPc/hAv8yHU60YU+vNOYDDbGNx9CzEmw8Dardw8wsm8cIX68C1YPw3qHVV
	Q5L7FGnheiG7PmS1CSYPyiK5UZNGQl3Kz5ny3H0BnDwt6iXqXWLE6KiUi+L+GSmjZiSb2DDxgED
	TUego8erqV9NyrVs/cEFihZ/ncEazd2+LWK3T6ieEKwIwkabiyKlvMqC/jSLy+0oPsAZkB8gWu9
	7V+47paA2M3mCh3QWwH2yRZFJig1d/PBCuGVsCfnvuo3wseNmaY9iH9mMIdEj9iNYL4YCLt5Cxr
	f6zZJIPutpT9Zo0BHnYgRBtAQeiwxWfM0sCB/iahplejA5ZpPWEGXiA3HmLVLTttrfd8kESqSo8
	sUg56NlEVo/JoH0jnvE3FwzuNStPz6w7uJuRX75UxQeGzVbhn781s//XSVT2p5CFNg+8Q7s2Wb4
	bnW5vRvQR/TpLrv3PwPh9p7jfr8s1ank0LvKUQxv5G4VWQVvkxBZPTBcOPU9JpY7PHn7AxF92sZ
	Sf6E+phBWar8EuF5tU72cs1hD9fTDRVwqEesGaOMd9lE7zDrcy0CfrOZO7nKc5I11uJW48CpYVf
	7xFnXcdyXHip3NTJVKUO5im0r8UvJjHFWihYiQqWTE5c2acZ3k4l355T907awkmm3MjurFRtdsg
	ag4AO0AU5csMr9HNrEQOgArFZHACIPjtvzH+idSaNr/WxVEdc/qAw3O1IQURuLmrS2yYfvw4Xtt
	RO+w8b
X-Received: by 2002:a5d:5888:0:b0:4cd:ce7d:f3c with SMTP id ffacd0b85a97d-4d1e8dbcc7bmr27455250f8f.9.1796739213871;
        Tue, 08 Dec 2026 06:13:33 -0800 (PST)
Received: from localhost (cmbg-19-b2-v4wan-170160-cust746.vm17.cable.virginm.net. [94.175.82.235])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17426825csm29803174f8f.46.2026.12.08.06.13.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 06:13:33 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 14:13:32 +0000
Message-Id: <DNFEW78WAR8L.18QG6EZI441T@linaro.org>
Cc: "Peter Griffin" <peter.griffin@linaro.org>, "Conor Dooley"
 <conor+dt@kernel.org>, "Alim Akhtar" <alim.akhtar@samsung.com>, "Tudor
 Ambarus" <tudor.ambarus@linaro.org>, "Rob Herring" <robh@kernel.org>, "Sam
 Protsenko" <semen.protsenko@linaro.org>, "Sylwester Nawrocki"
 <s.nawrocki@samsung.com>, "Chanwoo Choi" <cw00.choi@samsung.com>, "Stephen
 Boyd" <sboyd@kernel.org>, "Brian Masney" <bmasney+clk@redhat.com>, "Jerome
 Brunet" <jbrunet+clk@baylibre.com>, <linux-samsung-soc@vger.kernel.org>,
 <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>, <linux-clk@vger.kernel.org>
Subject: Re: [PATCH v3 0/2] Initial Exynos850 ACPM support for exynos-acpm
From: "Alexey Klimov" <alexey.klimov@linaro.org>
To: "Krzysztof Kozlowski" <krzk@kernel.org>, "Krzysztof Kozlowski"
 <krzk+dt@kernel.org>
X-Mailer: aerc 0.21.0
References: <20260929-exynos850-acpm-firmware-support-v3-0-473a69fc8a3d@linaro.org> <b8270c62-08fb-467d-9cd3-af06a70ad1ee@kernel.org>
In-Reply-To: <b8270c62-08fb-467d-9cd3-af06a70ad1ee@kernel.org>

On Sat Oct 3, 2026 at 3:08 PM BST, Krzysztof Kozlowski wrote:
> On 29/09/2026 04:11, Alexey Klimov wrote:
>> This series adds support for the Exynos850 SoC to the Samsung ACPM
>> firmware IPC driver.
>>=20
>> The Exynos850 contains an APM co-processor that handles IPC messages for
>> clocks, power, thermal management, and PMIC control. While it uses the
>> same underlying ACPM communication machinery and protocols set as
>> the GS101, the exact implementation details vary between the two SoCs.
>>=20
>> Those protocol-specific differences will be managed individually by the
>> corresponding protocol drivers. However, a dedicated compatible string
>> is still required for the core IPC driver because the Exynos850 firmware
>> utilizes a different initialisation data base offset.
>>=20
>> First patch updates the google,gs101-acpm-ipc dt-bindings to include the
>> new "samsung,exynos850-acpm-ipc" compatible string and adds clocks
>> descriptions for clocks that can be controlled via ACPM or by Linux
>> directly.
>>=20
>> Second patch adds the corresponding match data, base offset, and clock
>> device name to the exynos-acpm firmware driver.
>>=20
>> There is a dependency for driver changes on clk-acpm exynos850 series
>> which seems to be accepted/merged:
>> https://lore.kernel.org/linux-samsung-soc/20260915-exynos850-acpm-clk-v2=
-0-ffad4a6b3fb1@linaro.org/
>
>
> I don't understand this dependency. Why does a firmware driver depend on
> clock one?

Sorry for the delay. You're right, it looks like there is no
dependency.
Originally, I thought that=20
acpm_clk_pdev =3D	platform_device_register_data(dev, match_data->acpm_clk_d=
ev_name
						PLATFORM_DEVID_NONE, NULL, 0);
and adding description of clocks in dt bindings constitutes a dependency.

> You do understand that mentioning fake dependencies only stalls the
> patchset? I would have applied it now, but because of this question, it
> will wait and due to conferences might miss this merge window.

Yep. Well, we have now more understanding what is going on with ACPM
clocks, which ideally need to be fixed to know what should be in dt
bindings.

Thanks,
Alexey
