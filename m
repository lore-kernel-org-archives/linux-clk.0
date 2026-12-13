Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161526;
	b=1k1XPO8E/6lLG7T+TlJpgy/Vp0DVOXBjlbiJmgu6Xj9ZJUveEg6ZplyKCaSd+w57WGMn
	 KAFQbTqeEJTO1sarChfdbQTKom5mAvaOZBKtEcK7/nT9FhvqDlfJBDo1NusYRljTtXy1o
	 LaceFDZ4cXpSLAzwEFesZh9KXW0C8jnnmGpC5cKYhf341SDRVa4KfPDPpX9RDixUYw4vL
	 Qf+GLZtyy6n6Dgt0jRbTkQ7j1hwFcNTKp+qfXblcHnI0D+fvW6Ble4qtrZvIXt96aleQd
	 ctCOrS01TVv0UEOGGWUtscdkn4NVNvp+IefeB+q//GAMAPssIR6Yvv6qR68w5VmvQJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161526;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=n1rGYK6Dqbe+i4mSeuBdfYxB/CmKm4QXuTfS2+/TZwY=;
	b=qkEy+Y4S5TuU/mrCSqnm7RE3q96j8YhJEmf1lKtclFUVCPQhPO0WP9UbJOaFsFlaAybz
	 ZG0I9vpQ0I03pTGohGxIAbgWLMBDEYqLeaiczSy4WiRksiSMoyC6JlxNWZLTQzOn9Z5Nk
	 RzmGDxogPei09bT+h9wtvoeXD8VYaR6Q3wu9l96vzRDQvAaB+j2MoLn0xXMEaMjpMafDL
	 m1dIv7147aI+z6O11daWdJdzvgeAfakOdbJYgsp10yA573urkWGizCzaUb2OApj0ctpwX
	 k38XnaRli+P3KHO/U2TYbpZOfkWjxWuUbs4eWsL2EKSiniDiNE5CIwPqZkoWsb+f1Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oqPoGZl8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20C12606A31D;
	Sun, 13 Dec 2026 11:32:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oqPoGZl8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 754331F00936;
	Sun, 13 Dec 2026 11:32:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797161525;
	bh=n1rGYK6Dqbe+i4mSeuBdfYxB/CmKm4QXuTfS2+/TZwY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oqPoGZl8uipXW1igiEFgnBQyd9m8VQzrntLcOed5WKVZDip1GdAegKLPY1egAMstO
	 gf8XyscX/ot5IKDyLFUxEViQPwcI3ULlLu6alIfqSkPlbRTpivvReNuEpUCIZbvduo
	 RCr6rdARRcdGDOmRZEg2BZTdmY0PTGtcw5pleYlmqiiPHe6zbvHfkUD6Y6WKhqqd2K
	 d7D+xbLXzv/EJDR0bQPAD5of4jC67M8kXMLtbcQRM+nIgONerMUzTjOKR5pTKH42s9
	 fJjKwVyxZOvwVWvMKHufSWYsYbvOWdwKZd4gS37M1SQtICvtykKDkZDlZSppl5/FTL
	 5h5WqcSa3c5bQ==
Message-ID: <sashiko-outbox-266696@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 06/10] arm64: dts: amlogic: khadas-vim4: enable the
 USB ports
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-usb@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261213112510.961141-7-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
 <20261213112510.961141-7-tanure@linux.com>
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
Date: Sun, 13 Dec 2026 11:32:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: khadas-vim4: usb1 hardcodes host dr_mode on
  dual-role port
--

commit 1c17d2213fe42ab8c74846acba10b229dc8a336d
Author: Lucas Tanure <tanure@linux.com>

arm64: dts: amlogic: khadas-vim4: enable the USB ports

This commit enables the usb0 and usb1 controllers in host mode on the
Khadas VIM4 and hooks up the 5V regulator supply for usb2_phy0.

> diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dt=
s b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
> index 91f81f7949bf8..31868a1b4d4fa 100644
> --- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
> +++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
> @@ -475,6 +475,20 @@ &uart_a {

[ ... ]

> +&usb1 {
> +	dr_mode =3D "host";
> +	status =3D "okay";
> +};

[Severity: Low]
Should &usb1 use dr_mode =3D "otg" or omit dr_mode instead of setting
dr_mode =3D "host"?

The USB-C port on usb1 is dual-role hardware, and xhci-plat does not read
dr_mode, so forcing "host" has no effect on current host-only operation.
Since usb-drd.yaml already defaults dr_mode to "otg" when omitted, setting
"host" here encodes a temporary driver limitation into the DTB.

Once device or OTG support is added for amlogic,t7-usb, a Khadas VIM4
booting a newer kernel with this DTB would remain locked to host-only
mode and require a DTB update.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213112510.9611=
41-1-tanure@linux.com?part=3D6
