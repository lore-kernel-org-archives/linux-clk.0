Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361107;
	b=oKIQ1K1mt0CMrY1H1lTks2BJu6653HNGdTh+uZplc2apuNeNxYNlV6VHJueAPEoCijMF
	 nzd6FhNld8gKUStHCfV1A2CtTRNsh4ulvnhlrmFRCDCXrIHacrTbyB3aKN+QsG281kA3G
	 /GMFBF4GKWMjBqhHTeW7Al5J5IK2g6wgtNf3BmIpMrforlZ2oS/f20kkUZuf61bv2lqmm
	 IFGKXFyT0oJTNPQtbKRD//JuP5RiDkEf3VwYO/xsx6gRXmtUW7HiIvOwRFByPINJvMGfV
	 KNyt4xfoNAJa31jQ43K+z4g7/AIn6A3JGs/ixJnR2JulhsrgWDMnJvRZElnLF7TIGsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361107;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9JFvBNgHOPz1vD9ct3sSrRfKnAnXLwDOeowBIZ4DjnA=;
	b=gTKd/lYSHVbzqUvrEskrCZbaNyeZe3lL8v4L62I54uPnRaivuY8KWi+mtoEgBwCTLmLZ
	 UXKufiz0ripD6/lriLaaRg+OzJUY/cJydG/vfm9POhJWhTRD2Ost7eh8P3S8iZGchAzdb
	 olDaVR/O2yFgswrEHZBySijKP7DlpqmaOZSghifUddfhiLcSeFzrFBmY8zlP5tUm3KYP5
	 4Xhx3PbF4AgPDNH0DaiyYoRN4dLSbu+88b+7Aad7w4Yyv3GUAUZ2IChNskNpzQSiEOhzN
	 UIAUewCIqlxXUutdt/qTmlxvbh3KDb9vGUsvQ80wuvvDoKEwE1dZGlsRyA8cHi8v4Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YvH/aB8V";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06807606A31D;
	Tue, 15 Dec 2026 18:58:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YvH/aB8V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C2401F00936;
	Tue, 15 Dec 2026 18:58:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797361106;
	bh=9JFvBNgHOPz1vD9ct3sSrRfKnAnXLwDOeowBIZ4DjnA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YvH/aB8VafPMMLG3KMMcWo59QL6htSOzEQWFhgKz/QqqUhHHf/hxCi1Koq++N8gu1
	 MyjFPJVZl5eMUUq6OAp0j02rZyfTLPbd/F3GcxG2gf0nqFumfl00h27YmRJGGEh97m
	 0eWwYYU2yoMcmkWM8E0GOeKBmjRvScRaivCe1ZL9HdY9RXwb/I5QKr1qMxyeowaVV+
	 14NpN46s5wxQwuIV++QunbTXmBadAajmwYGvduIQG2A5FzJe2mSty6ks11+XA6pTJU
	 Lwf/qb1KIz5d9gjEVyFjWODzKWSOXC8BbcjE8NDFzKOsPrHuwAQAhALzIu0PQhvGs1
	 IJf6o1gEon3Rw==
Message-ID: <sashiko-outbox-271293@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/8] phy: qcom-usb-hsic: do not run the sleep
 calibration clock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-phy@lists.infradead.org, linux-usb@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261215-msm8974-usb-hsic-v2-4-f0ecf46d43bb@oss.qualcomm.com>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
 <20261215-msm8974-usb-hsic-v2-4-f0ecf46d43bb@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 18:58:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] phy: qcom-usb-hsic: missing Fixes trailer for cal_sleep clock
  fix
--

commit 17666941b549b41a9495adef5732f5a72760f888
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

> phy: qcom-usb-hsic: do not run the sleep calibration clock
>
> With the cal_sleep (32 kHz IO calibration sleep) clock running, the
> HSIC PHY engages its sleep calibration: the strobe/data pad
> calibration converges to different values than with the active
> calibration alone, HSIC_CFG reports the sleep calibration state, and
> the port no longer detects a device connect - an onboard HSIC hub
> signalling its attach after reset is never seen (observed on the
> APQ8074 Dragonboard against its USB4604 hub, by comparing the ULPI
> register state against the vendor kernel, which never enables this
> clock: with cal_sleep enabled ULPI HSIC_CFG reads 0xab and the pad
> registers 0x0f/0x0d, without it 0xa9 and 0x10/0x10, matching the
> working vendor configuration).
>
> Stop requesting and enabling the cal_sleep clock.
>
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.co=
m>
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

[Severity: Low]
This fixes a bug where enabling the cal_sleep clock breaks HSIC device
detection, introduced when the driver was added.  Should this include:

  Fixes: 605b8652f7f0 ("phy: Add support for Qualcomm's USB HSIC phy")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-msm8974-us=
b-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com?part=3D4
