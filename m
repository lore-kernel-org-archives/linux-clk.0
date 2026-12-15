Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361442;
	b=0mxepEvOPAjSke2hdZ+nKWJoncZePsQxsi2kHt+OZcCMVOlg3I2xvz3APxIa4GpEZc6m
	 A8b8cS5D1Id6/rgIX5jH2taqUKKAOwouaK9S457EY/fWDlD9KyWsDpItUKczAUiAmkwDj
	 tquRTWc/zqpg+dv+TmPxVkP2MxxAFnXVKEvaIZDMBtbTeumB2z8l+o4wOZ7TJBXL721py
	 lmxbbf75lfx4oj57VdWv0OXeyIAW0t7LsmubU6qaO5c1KqcCHwtO85XD0YoZcpGrSnSqF
	 //Tx5ToXZeNxYX/i92ycUQ14EQ5tAbtA13RWwx8jhTWYsJqkc+K6ODmM11QE7crT0jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361442;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=inFBuGuAJ422uWvTFjCcaaZ3eJ6ILIbD9uI0Atj3e6o=;
	b=fWxfvq/UGHzQWEiIceaxynCw+txvZTGKHtsqTnd3cSSX8wKGyH2G8ATNBF6JWxmd9RnG
	 QgDiXOpzMMKb8tmC5KkyY0nacShbqLr63gSl5HmVWgcWRmGFDrb4kcQkvxkVao8pIXsha
	 JBydNdAq3L1n742EBEr+Z6hZHmE6OG5/JtKf5RFPQk1+Tssy9iYVlqpMXa8klTcdlY7J5
	 4kJyHmMULJPKA2FSnsjh04kznCfk+ClGV8croBK154aYoXC8Mnwsv7k/luZk1xW4tPJfj
	 5wpPOKE/pVwf6mU1opE4CLSvHT+XhAlVa2T3ZF45QGNG7N/PEItzt3Rie250eKMqgpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U9JWQhqJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C376F606A31D;
	Tue, 15 Dec 2026 19:04:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U9JWQhqJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D837D1F00936;
	Tue, 15 Dec 2026 19:04:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797361442;
	bh=inFBuGuAJ422uWvTFjCcaaZ3eJ6ILIbD9uI0Atj3e6o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U9JWQhqJMuSLmj5vJcXmsDn5NVGKimA3g1CEvLvQlb0ALIGlxNtNaCMXWIEyUxV7X
	 AHncip2W0WTR36XgRpYIy++GSoKhNT6CCCBSj1ZhaWhvDYLwBCgY5duNFIhkG9x7pU
	 kak2TfXyk4PUZU7pFDmVXOaqZTXlk0/ciW/M3jx5SRhVKorCqNDMrDsVuHwEDkLWiC
	 KWoXOazP/4wQ3eK1DFqA7HkDw01Z+rknLpx8zGkK9f+UbqcLz0vzVbnnpJ3ypXS0g0
	 Fc5/Za2eo/e+3BjbYyvXBetErmMJminrgkZTMSAajw+hsA1c5VJpsazhgGhYYYK6Mz
	 6aRH+itHikGKg==
Message-ID: <sashiko-outbox-271305@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/8] clk: qcom: gcc-msm8974: attach the CX power
 domain
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-phy@lists.infradead.org, linux-usb@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261215-msm8974-usb-hsic-v2-3-f0ecf46d43bb@oss.qualcomm.com>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
 <20261215-msm8974-usb-hsic-v2-3-f0ecf46d43bb@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 19:04:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: qcom: gcc-msm8974: commit message misstates desc->use_rpm
  behavior
--

commit 826886c5eea7b686dd2c1cc4f98ab63c6de775e4
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

> clk: qcom: gcc-msm8974: attach the CX power domain
>
> The USB HS HSIC GDSC sits in the VDDCX power domain and its consumer
> requires the CX corner at nominal or above while operating. Set
> use_rpm so the common probe attaches the power domain described on
> the clock controller node and the GDSCs register as its subdomains,
> letting the genpd core propagate consumer performance-state votes up
> to CX.
>
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

[Severity: Low]
Is the commit message accurate about what setting use_rpm does?

Neither power-domain attachment nor GDSC subdomain registration depends on
desc->use_rpm.  platform_probe() and qcom_cc_really_probe() attach power
domains unconditionally before checking desc->use_rpm, and gdsc_register()
adds GDSC subdomains regardless of it.

In qcom_cc_really_probe(), desc->use_rpm instead enables runtime PM before
clock registration.  That causes clk_pm_runtime_init() to mark every GCC
clock as runtime-PM-managed, letting the controller runtime-suspend and
drop its VDDCX vote when all clocks and GDSCs are idle.

Updating the subject and commit message to describe enabling runtime PM for
the GCC controller and its clocks would better match the change.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-msm8974-us=
b-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com?part=3D3
