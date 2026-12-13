Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797157104;
	b=MaBHhb/9kCfoSpcLGnDDp3jIuIqi8ewXxpxHbPJz9Any/zmRy/46ZOCvkks9Tw1Vvlqo
	 8ncogpp5sJAsVko/NLu9x6vdDDtT3YpEC1Drxm5r/mLF8rbTeBWZhpskhJ9uA2Ko0NdiE
	 9JScsfVSDG3dSOFbXC6jzVrbuBm3ogwkZaLDqtjUrawglPAKldvE3e+rvTcj5ZnBAomxB
	 trSitOXlh1swoPvFQ0Fh+0vK8XIJHymHBqJFuYcOz6ROngk0JNSjmMvCo4yDhv/rCNcR1
	 yNTPXAmlaByhkOnBPc4SscZr26KZRnPVZYKofhtbJyfPD0kfCMyGY4PWtnGWm4N5uyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797157104;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NGLy8OEjf5eSwOnrOhA+XUDPb+w91sEw163D0+KFhNM=;
	b=S8/CcwYOTluq8DbeTcXw6XLZ6U0I1cxgoIvzboIgrkg6bU2m7eiGaC1XT+/P+zBUWuBA
	 lAJPfh20Vh1fT7/2TlcYgAk0tMmBA19VISRbrMcn54YoV4Aj08bxgxm32lahaOkKg6a9X
	 InRNvRxf2hZzWozy0aoB33rBbsTdLTJLFy/9LWVJzZXhXnF2AGE+nvHK594omXevt2fwN
	 IxqYKKQvJbizLtkMIqvY0J99FVK43fVhQratD9bJw1LQb24JyVVRyHX48tFMRe/kUMJFu
	 aueFdYGsbo4PEj22EaEHxRZdMt/ORYkzxihbvCIqMWt+TagZE+qZWR53wtPvhTBXeQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kL9fkzvL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81129606A33E;
	Sun, 13 Dec 2026 10:18:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kL9fkzvL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7762D1F00936;
	Sun, 13 Dec 2026 10:18:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797157104;
	bh=NGLy8OEjf5eSwOnrOhA+XUDPb+w91sEw163D0+KFhNM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kL9fkzvLTF/pHKFvUiurWBk75H4jCV5ZXqrNIfF2p9Rbj0stGOEmR7ptrIIEsxe4b
	 Q3ZXDNd37UIek011TSDq1JXdN3o6VdxaCM8xhONaLCXLMkyeuVGgZO6F5jHLLk67xX
	 qt/bvafRpR7EG/vmCd3iHA7o7TfGqRK+YS3jUm8VMylv32iEWGUt66oqxJayiOKezT
	 rqgJXuP+ojaMSgrfKtxGUDjpY7M6hCE9To3FqsQ+iXCGSH5+582cc+vKCL0tRwNouS
	 XFaGxVV8DC0voZbuMVZRHKkqZxZz7Dvy7VDl2coWdNcNCetRlLlmxRNaJ4yAeDFlHQ
	 vdeVjqV81L/AA==
Message-ID: <sashiko-outbox-266623@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 22/22] arm64: dts: amlogic: t7: khadas-vim4: enable
 the GPU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, mfd@lists.linux.dev, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com, lee@kernel.org
In-Reply-To: <20261213100421.907799-23-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
 <20261213100421.907799-23-tanure@linux.com>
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
Date: Sun, 13 Dec 2026 10:18:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: amlogic: t7: khadas-vim4: &mali node out of
  alphabetical order
--

commit 552fede48bb15bc880ec73051545700274eb0c79
Author: Lucas Tanure <tanure@linux.com>

arm64: dts: amlogic: t7: khadas-vim4: enable the GPU

This commit enables the Mali GPU node on the Khadas VIM4 board and assigns
its vdd_gpu power supply.

> diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dt=
s b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
> index 7409f3b51d892..f69a3158c4d6f 100644
> --- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
> +++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
> @@ -299,6 +299,11 @@ map {
>  	};
>  };
> =20
> +&mali {
> +	mali-supply =3D <&vdd_gpu>;
> +	status =3D "okay";
> +};
> +
>  &gpu_thermal {
>  	trips {
>  		gpu_active: gpu-active {

[Severity: Low]
Should &mali be placed between &i2c_m_ao_a and &nna_thermal to preserve
alphabetical order?

All existing &label overrides in this board DTS are sorted alphabetically
(per Documentation/devicetree/bindings/dts-coding-style.rst), and placing
&mali between &a73_thermal and &gpu_thermal also does not match the SoC
DTSI order.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213100421.9077=
99-1-tanure@linux.com?part=3D22
