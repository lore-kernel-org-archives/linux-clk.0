Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796236522;
	b=AyWg8KM8p7SWWp68dRGAhTQqyiki/Er6gad21BZTqffYJa1n30Yj34Y9j3kf/7+IZQMI
	 dUthbvONDTUezfdpHi3kvB3wwaT4LNmShjPZW93WwMR268LaJxdRhT9o3YFKlu4yuwdSx
	 v1VqtPt7asnkdu4B8jTnR0VNZapM4MkDQnF4D3g+TLPwz17jFP5V0uP955iNwX75QX/ap
	 0F73jqaAxu7+0TmdWHrUz5HbpPI5y6WK8saRg8ZYSBDVBYYrYd6JLqXFt0TDmVCs9oNru
	 8+9wB/9NnQOLNWWjOk9lcmO5nakrS4RX8NLWyKi5ukisIQ7es66cYwYtI0HA0NwUsGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236522;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-ZohoMailClient;
	bh=2ouKyB/ksshCNy79MM5SkmQYaJM8iUmYg86YBAUvDJg=;
	b=J/nF7sWdPgdywsE6hN6W1LNtRJKCxx+3VmZRwPcrknMQlm7urrzLQt5sqCmbKb3r/Csn
	 5ZNOwy8jFEjEznMi5CsMAXGwrirBxUNOg8yO6G/X0XMotl62ZzXowsmYfCTNm1DcoIThA
	 AJcD6LxlTM85VEIPxxpKZtZx1pbq827ksjR+ybYq1RDR2ILgh+VAnaJ4D+g/DMAivu3a4
	 DY+58e/Hn9xzZiHVECDGvBmhl7IxPzLE7hogHqQ1n3kHC7jp+FTBJzE5oa4cu3ECwI7cF
	 vV7DdzlPr/++NscDxmha9vegrfH0HGsKXH/xy8BZXtokXAkI8BWCz8K7+tfhD0MYFDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=Ftn45ANj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com [165.173.180.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D3CE606A6A1;
	Wed,  2 Dec 2026 18:35:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D3CE606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=Ftn45ANj
ARC-Seal: i=1; a=rsa-sha256; t=1796236458; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=E8wpmDlJWwS+pMCP2wlfLo8VcerHYIvCsJLH9UMXe6b0GuFifA3zqq6d1KkX159hVv5DVe3TNVvJllM1Zx4aGmMDLmrDktYln46m1KGXNS1riBnHkWMiWHlHShXYe9kO7gTGxRLurl8UQVxK/3VAQJSoWzhEpDrTfwfwNnlFImk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796236458; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=2ouKyB/ksshCNy79MM5SkmQYaJM8iUmYg86YBAUvDJg=; 
	b=HCsruwk4jo+UiESBKC2Ky0Ef9HMIkKBvsuGeP/+duLq8OUpG/sVB4fQ5BkZyqmoQhLYLwWoOvgSgb2XYM1EfTqhMFgX5NXh4pR7TTEFaNCnxVeYhxqJP2+LX3vJnmqs4yLo5ROhhQKiB40VM8S3Di/UdchOqP1UsfdF/7sHb7M0=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=detlev.casanova@collabora.com;
	dmarc=pass header.from=<detlev.casanova@collabora.com>
DKIM-Signature: a=rsa-sha256; b=Ftn45ANjqALhNd8YbutPPoAcypx2WzdRJ55Liz4zKqcXoBYmXM0pmMT1+mgPzGOy5WE/aWj3ZmMkJvTvBAclAJ36sydexD2lvc1PNbLNNZo7JNaM2NF/MTZeoysfUr5+XRLkOrmE0tRBCqazmmxnlD+S+Ut8aGIbN03ZfOunKhw=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=2ouKyB/ksshCNy79MM5SkmQYaJM8iUmYg86YBAUvDJg=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179623645659827.36550352070776;
	Wed, 2 Dec 2026 10:34:16 -0800 (PST)
From: Detlev Casanova <detlev.casanova@collabora.com>
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
 Daniel Golle <daniel@makrotopia.org>
Cc: Paul Kocialkowski <paulk@sys-base.io>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Hans Verkuil <hverkuil+cisco@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Philipp Zabel <p.zabel@pengutronix.de>,
 Sakari Ailus <sakari.ailus@linux.intel.com>,
 Michael Riesch <michael.riesch@collabora.com>,
 Mehdi Djait <mehdi.djait@linux.intel.com>,
 Gerald Loacker <gerald.loacker@wolfvision.net>,
 Dustin Lundquist <dustin@null-ptr.net>, linux-media@vger.kernel.org,
 linux-rockchip@lists.infradead.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-clk@vger.kernel.org
Subject:
 Re: [RFC PATCH 0/6] media: rockchip: RKVENC v1 H.264/HEVC encoder for the
 RV1126
Date: Wed, 02 Dec 2026 13:34:13 -0500
Message-ID: <LLbdZnDpR_Ocos6pPUNxeA@collabora.com>
In-Reply-To: <aw7daSLpIzp5eKtc@makrotopia.org>
References:
 <cover.1794666330.git.daniel@makrotopia.org>
 <aw7daSLpIzp5eKtc@makrotopia.org>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"
X-ZohoMailClient: External

Hi Daniel,

On Tuesday, 1 December 2026 09:44:57 EST Daniel Golle wrote:
> Hi Nicolas, Detlev,
> 
> A follow-up on question 3 of this RFC, after reading the VEPU510
> thread [1] again. There the deciding criterion was memory protection:
> an encoder that can confine its DMA through an IOMMU gets the
> DRM-style driver with Vulkan Video in Mesa, and the V4L2 stateless
> interface is for hardware that cannot. RKVENC v1 has its own IOMMU
> (two MMU instances, venc_mmu in patch 5/6), so by that criterion it
> belongs on your side, not under a V4L2 interface. My cover letter did
> not take that into account. 

It is not that set in he stone, encoders with an IOMMU can have a v4l2 driver, 
but the DRM-style driver requires an IOMMU for security reasons.

That being said, because of how device tree influence the IOMMU subsystem, it 
is possible that both v4l2 and DRM-style driver can't live together easily, 
because the DRM-style driver will probably have to manage the IOMMU itself, 
whereas the v4l2 driver can just rely on the IOMMU subsystem.

> So, more precisely than question 3:
> 
> 1. Is RKVENC v1 (RV1109/RV1126 "vepu541", RK3566/RK3568 "vepu540") in
>    scope for the DRM and Vulkan Video work, or is that limited to the
>    VEPU5xx generation (VEPU510/VEPU580) for the foreseeable future?

I see no reason why they wouldn't qualify for the DRM-style driver, as long as 
they have an IOMMU.

> 2. If it is in scope: is there a branch or a description of the
>    kernel interface I could start from? The RV1126 back end (register
>    image builder, recovery, devfreq and cooling) would carry over, and
>    I would rather contribute it there than build a V4L2 driver you
>    would then have to retire. One practical point for that path: the
>    RV1126 is a Cortex-A7 camera SoC without a GPU, typically running
>    OpenWrt or Buildroot with GStreamer serving RTSP. Is a GPU-less
>    Vulkan Video device in Mesa something you expect to be practical on
>    such targets?

My current working branch is at [1] (rust kernel driver) and [2] (mesa UMD).
Make sure to always have both synced as the uAPI is not stable yet. There is a 
preliminary Variant support (vepu580 + vepu510) in the kernel (same repo but 
branch detlev/tyr-dev/rkvenc-variants), but not in mesa yet.

Part of the work was to create the mesa vkcodec vulkan video driver, to have 
an UMD only for video, not linked to any GPU.

The kernel driver manages iommu/clock/power/reset... While mesa translates 
Vulkan Video commands to register values for each HW.

The interface allows userspace programs to send register values to the driver 
for writing (the driver also validates values and ranges). Address registers, 
in the uAPI are passed as BO handle + offset in that BO and the driver 
translates that to a DMA address.

Userspace is then signalled by a fence when the work is done and gets the 
register values it requested to be read back (like the output bitstream 
length)

> 3. If it is not in scope: would a V4L2 driver be acceptable for it?
>    Paul's stateless encoder series needs a second implementation from
>    another vendor [2], and RKVENC v1 would be one; I have offered it to
>    him in that thread [3]. Your concern in [1] was that an exposed API
>    cannot be transitioned later. Without DRM work planned for this
>    block, the V4L2 driver would be its only interface, not an interim
>    one.

As mentioned, there is work (close to an RFC) on the DRM side. Using the DRM 
subsystem is more future-proof (beacuse of the move of complexity to user-
space and simpler uAPI to maintain. e.g.: FFMpeg officially still has no support 
for v4l2 stateless decoder)

> On the rest of the RFC: the Sashiko findings and the Media CI checks
> are being worked through, the bitstream overflow handling in
> particular. Question 5 is settled: I have an RK3568 board and will
> test the vepu540 variant before the next version. The next version
> waits for your answer here, since it decides its shape.
> 
> Dustin, thanks for testing this on the Comet. Noted that your
> Tested-by covers H.264 only.

Detlev,

[1]: https://gitlab.collabora.com/detlev/linux
[2]: https://gitlab.freedesktop.org/detlev.c/mesa


