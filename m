Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797222688;
	b=X1fMnIach//LCXxOS20pw1LxKHiCuGrHkmmbrssCHkIO4+WIxV7/B5/Wr+m4zdnzf+8Q
	 I66PjrTjWagdVe1NNbrNwlBM3ofILN31wYi3HgoQdmgnHtC7SDIt9n8uVJ5Y5y1h93g0r
	 NyxqnCl4EL3oQwaz8B6CDmLCBotv003rn+zwty1eLQRUldCfbZ32Yumq6ZnIvzT37hepg
	 6AbL9X9Tr+4Q+DMF68R9z7fEYitRwymIEIDaJMyvPOKIDw6tRqC29d+Ua8+Ntu8PBCVxA
	 cl2/UAc7q/pr2lI80iEdTY3dt2370z8TeQrX8xl61SVZuoV+1mv4v3QWhD8hsdBXgtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797222688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gzZ2E5Xw38HVFhuGMHSU3ZPw+JYSCwo9DXvii/gyS74=;
	b=AER75AP1V6y85409S0bomrQO7eZWkPH2CuHcpAMFEtroTFKdHJkRoTLyoEQJSJwP0fAU
	 YVEE92SuV3QAKhxocMYEXP8BRfuYQpFJuLSgiAlGquJGy32b8CdtRlTlDPcGJTcsB9uNJ
	 IBHXgClxKfUzyRRjChN9hyvFq4rt9AHpSwkG9wB7wUXwaksukFg8HQX7tKx1rQxwhhyzV
	 mXF0s4G/Oc9kHBFJuZrBNwCF7Sli2E4RVpv1yyPEwDwIsv/X7879S+DWJuwqXzoSKN0ox
	 0/+y27bl4ZqL0zUIih5jI+k0LUO+ahnZLAP5v1CIYt0tayLxsZglsZyJRG7DS829v0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IyM9LeVB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 895D2606A32D
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 04:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 895D2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IyM9LeVB
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so3676690a12.0
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 20:31:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797222687; cv=none;
        d=google.com; s=arc-20260327;
        b=RTr6vl8A+HG+vEMZGpb3neD2P0SHDtO0j7qckaShCWFFAVwXYJcx6JawdIqA4FYXQZ
         iml5xgFOU46aJR/3aV0PHUszna4yOZ2tLqgqlvPKXOWnoH5n9LqJuIdu7vGyj0fUgE8t
         lnj8pwy2YJ7iIfy5+vx50QFpOLrSZhWWnYceZlMxaH5aJEPEhCWkLamPfMXVSNjeOVCX
         YbXXhpcuYlCHOLl1OyTQO/hrcxVnKbYfYRDRNmIlbc6N5hAWA4i0Veb+dE7GuYvtLDIf
         mzKsbzCpP2CKY5NflSJLv8mTh3DyqxSzTuqNlXpUudne15XztU1lNJDepraFDiXq3fJV
         LcvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gzZ2E5Xw38HVFhuGMHSU3ZPw+JYSCwo9DXvii/gyS74=;
        fh=d86oV4bGF5XggJa9m07Iegq8tZzqbHLNi3nTvD/BQ+o=;
        b=JLVhcmAtehYapdxZ8fPWSfp2WD6275nN8N2aAzDI9xEfwLL09lEbHNsxrHkc80Z3/J
         wZrpvpiTGdKpUwpL20k1i/KYFUhqsJ3IuyMzE2DsHM97sRSQK/sk6Y61YrzpanEitlYm
         DwfPNu86b7NRxDQQy1THBtS4HerRbdPf3f+g8nFzfiMCltdh1zOyoCxoyng045yzzQWa
         koWenfv6UHfwwpfwJSbBOTt00sLV51uh5kxHiKaCQP902h6/+jmtfdK8viVhHxMQowMQ
         kiCnEtQwB+aPzlKjP2DLUxGKz6lN/OZXPmu4NXoBdFoQukIIa5GmGAb6wXHOeArDBG4Z
         mDUg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797222687; x=1797827487; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gzZ2E5Xw38HVFhuGMHSU3ZPw+JYSCwo9DXvii/gyS74=;
        b=IyM9LeVBFr+xq11i86T1q5JvaBF+49YlS3MpCx1M8PQIGZXOjYQEu11vNAgXW6syu2
         tOgYk25ivztYt3H5JEHrOPhP5ruSBEFB3/bgA/uhwiXE5+yXBreO1hH9m08yVnD7Mm7Q
         kd/tSU/eGKDGvctk5JZ3aa+jl6lxDTr2cYGqCTamiXe6iX38l0B/VRodqwix4LaaO8UZ
         dQZ1iBp18AjZj8mMeZl8i/ISDsnrU7kdZ78B9Hu8A0IcxeTQ8ChHt7TbRB55g8Sd/nH+
         e5aw+97NiyrH13tK6NSNZk5a7Z5BKMWuZymEKFopnwX1CewGKYSHmEwB7+MfGL8Sl6S6
         dq7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797222687; x=1797827487;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gzZ2E5Xw38HVFhuGMHSU3ZPw+JYSCwo9DXvii/gyS74=;
        b=CEIG7mB5mHzGgpLtyiDlIgGAW0+C2XJHqL+nw2AwEgiqZ1iqjepcY8PSTNL4n6L+MK
         mjq32Wz2TDypKiQqeByjcLKk15bQYEU67u8599CBQ8UnchIxoSdVTZf0SivhHYnAOmB3
         eQZF8FiRt2nHdglt6OKiZ5BjtTNwgLhpqErLRsyJxevBpOZ1PcD9zkO+ex+Gm7VK06xJ
         ZNJT/yCCGEXlIiTVpfTZFf0+WiL1Flv51GqLnN1n2JVu4mpi9i9dN20fCnH/reHLodcl
         RvSeDTwbD9km3inbuwDAALArO3tq59gtKwTJd0QW5oIihLbw4shKwxnsNMBp+ZywnTXT
         3bZQ==
X-Forwarded-Encrypted: i=1; AL+hErELOf0uUddQsYpF/8Y1TaB8K9ZbGpWpr23wTxjxzIFq0D9lvu/1jMejD/dSrwcV+wl/x0jwPogPdDU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFg+PWRV9ckSC/Y/cjO/QDOrbDInh/JRKQMg8t4qWDcSK48W+xa
	j5Lf4KMMhQ6h1PaHg/hx5CvjCUpF+X8dpRbcGvGOjvLSpnytPBI9WaPpNlw/VTZmpXGdTKY+PtS
	T6waqtjkhjUUF+1evCLFSXoFKTMWNIw8=
X-Gm-Gg: AZFdTZeZIN9Ctp+T51aHiw/GD+cgvkhO607voBFdjfCDcHzN4xjgxr2RcBLrCXoLm48
	AEYoYkk2oaOgr41/rOLmgnDxaSVAv+P0nZyuiy45rQ9TFg29tc6FJo5Gjey9cEhZXftlrL0WKjx
	sdyaB5Vvjkf1178OLDPclLFamb/HlwCXwgaLpkIRkIWt879Sq0uTsftda3sTQT91xHeS8LvoBsh
	9AoNGmZfpLDHBpuEbZVhs9LGSXxDVLVQndCuhd8tO/6jjpNvqbgezTpGJQBFEE+AfQYId+/CIsF
	HyarIJNQfyMdVcO576r9y/sOY1+VsI25IIAMhvXe8RtCnMMk/srmwWY6utz7cBZc3VM+WS5CNtz
	DSq6tWx1yYAf5tIM09p+esGZ9wJwhyYJpECoEb4L8Df5WVmRoIe3kT70dsBf91AJq6h34pvBhqb
	qfR7TYti09pwD1gW8aJNDSktxM7kY=
X-Received: by 2002:a05:6402:2b91:b0:6ba:b340:4d1 with SMTP id
 4fb4d7f45d1cf-6c3c7510a2fmr2476112a12.21.1797222686629; Sun, 13 Dec 2026
 20:31:26 -0800 (PST)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-sm7250-v18-0-954befb935bb@gmail.com> <179722005695.1366814.4337619772375882019.b4-ty@b4>
In-Reply-To: <179722005695.1366814.4337619772375882019.b4-ty@b4>
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Mon, 14 Dec 2026 10:01:13 +0530
X-Gm-Features: Aa3M54oBJJaYiPZZPIb3B6oREGBJtamEHLWGGaTmOBcq6fHhxW7GRaBnvR6cLhM
Message-ID: <CAA-+ukJoeKbr8sphqCtRCmf5R+0SGGEcWZg6L3UwanhTzTvGeA@mail.gmail.com>
Subject: Re: (subset) [PATCH v18 0/8] Add initial support for Qualcomm SM7250 SoC
To: Bjorn Andersson <andersson@kernel.org>
Cc: Taniya Das <taniya.das@oss.qualcomm.com>, Abel Vesa <abelvesa@kernel.org>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Amit Kucheria <amitk@kernel.org>, 
	Thara Gopinath <thara.gopinath@gmail.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, Robert Marko <robimarko@gmail.com>, 
	Guru Das Srinagesh <linux@gurudas.dev>, Viresh Kumar <viresh.kumar@linaro.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-pm@vger.kernel.org, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, Petr Vorel <pvorel@suse.cz>, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, 14 Dec 2026 at 09:18, Bjorn Andersson <andersson@kernel.org> wrote:
>
>
> On Sun, 06 Dec 2026 05:15:11 +0000, Sreeshankar K wrote:
> > This patchset introduces foundational upstream support for the Qualcomm=
 SM7250
> > SoC (internally codenamed Lito).
> >
> > SM7250 is an ARMv8.2-A platform manufactured on a 7nm process, featurin=
g an
> > octa-core Kryo 475 CPU configuration (1x Prime Cortex-A76, 1x Gold Cort=
ex-A76,
> > and 6x Silver Cortex-A55) and Adreno 620 GPU.
> >
> > [...]
>
> Applied, thanks!
>
>
> [1/8] dt-bindings: clock: Add SM7250 global clock controller             =
                                                                           =
                  =E2=96=95
>       commit: e0c8b7ba8cdac9cfd28a96139d2061d70c28726b
> [2/8] clk: qcom: Add Global Clock Controller (GCC) driver for SM7250
>       commit: ed1e900a76e022c96be0cbd9254bec998db1fdd3
>
> Best regards,
> --
> Bjorn Andersson <andersson@kernel.org>

Thanks,
Sreeshankar K
