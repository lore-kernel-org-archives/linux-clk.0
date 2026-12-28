Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798437223;
	b=GvEpBT/+GD9Wn4uylk6rQ7yvNS6No+3cValYHivdvugbQmZsbzSz/4XccjWMtQWSbgH7
	 mx/Ju3QH7e0EsqXfg5CLS4VcYm/d6Q9R+O8xZ7Tgs8R8qfXeulHQlPn1AOqlZkRH1BxVT
	 ATWDkbep7rPtLnqu7Y+xAUdnjoIe9DWWoBkxwXqnrmpgpu2J8JRKmZ/tQBXiR8hByIuV+
	 4XUbERkDdj7wIB1YT5m0805FB/9O+KAyqfISrRFwyEXdmjprvnjn2f7B2MIniXSs56PbT
	 mtzXI4tBFcbn3OFsvD8RhwwMwdDXSYfA+OMpXVbMYJGkdkCZ4hzmAKh5yUvzkbWywAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798437223;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NOaXEIRzxCOlyqeg1lxoqzMbZdiUYMpHZtM+XjX8K4U=;
	b=M43aBUlOrPdOlwmjUvqyIk2CQK3Wy9HaldHoUdfTadh6hfR+99vyXgjY/L2DPZ8BIR1I
	 gxS+eecfzJNKBeEQYJ6vai6W1IeqdpTcZ8ELZyKjHYtKWsTIoHuUHkUphugaqbywWAGSU
	 toBp3oaqxUcm+ZDNNw+6pUDHwQKATtVArfRLCeePqYqnIzwULNCanAka9GTbmOqq8hbkR
	 XjA0ODrhwqzekwNhLzLLfVx9m6Xet12fNEsZRQ4hCDPuOR1DbqnsFQ2SyYpzaWUWahlMd
	 j8EU7K98MHi2B025zslWHLhCUiBUTvGgS7HKaNZmGQy0hAO5hLOupER+fST4njoZe4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JKeZx/Pd";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32935606A31F;
	Mon, 28 Dec 2026 05:53:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JKeZx/Pd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C63EE1F000D9;
	Mon, 28 Dec 2026 05:53:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798437223;
	bh=NOaXEIRzxCOlyqeg1lxoqzMbZdiUYMpHZtM+XjX8K4U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JKeZx/PdAX+ddjrydjt9ywYVepv98/WHx/M18gXOA3AGR+AeJMwcsmofVPMfXOs7r
	 7u/CQBZv8qxYeW2faoS0AYjgKaXbWoAajWJGC+P5ysfRqNRGtbBje6LQpZhk5JVHPt
	 5uq7s2EdStB5G5rQbMgV537OrqODaaYuZ38/1FZuhYsGJZ5ZrR0zAvbWd2bu9Zi4nY
	 w2J1oR3u2tqzY/DSYioxf3NjyV7LbspYe05F7DdgkwvmOp/hluPL0KHTwYRXWvYv/r
	 b2DeysCLjj6NhgvPElPZxuvcdw9OnSLmQKlhFtzGFFUfZ1tKOPwB5HyR2Vw/AyFIDB
	 lopCvJnW319UQ==
Message-ID: <sashiko-outbox-290017@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] dt-bindings: clock: Add Qualcomm Netrani GCC
Reply-To: sashiko-reviews@lists.linux.dev
To: SignKirigami <prcups@krgm.moe>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261228-netrani-clock-v1-1-72194960bb04@krgm.moe>
References: <20261228-netrani-clock-v1-0-72194960bb04@krgm.moe>
 <20261228-netrani-clock-v1-1-72194960bb04@krgm.moe>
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
Date: Mon, 28 Dec 2026 05:53:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: clock: qcom,netrani-gcc.yaml misstates SM4450 PCIe
  clock input
--

commit cb07aa6aafb1e889d5ed5efb258398f85310c784
Author: SignKirigami <prcups@krgm.moe>

dt-bindings: clock: Add Qualcomm Netrani GCC

This commit adds the Device Tree binding schema and clock, reset, and
power-domain ID header for the Qualcomm Netrani Global Clock Controller.

> diff --git a/Documentation/devicetree/bindings/clock/qcom,netrani-gcc.yam=
l b/Documentation/devicetree/bindings/clock/qcom,netrani-gcc.yaml
> new file mode 100644
> index 0000000000000..ca641d37db41a
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/clock/qcom,netrani-gcc.yaml
> @@ -0,0 +1,85 @@

[ ... ]

> +description: |
> +  Qualcomm global clock control module provides the clocks, resets and p=
ower
> +  domains on Netrani (Qualcomm codename parrot).
> +
> +  The controller is register compatible with the SM4450 one, but its clo=
ck
> +  tree is not: it has no GPLL3, no HLOS1 vote clocks and no VCODEC0/Venus
> +  functional clocks or associated GDSCs.  It adds the QUPV3 SE5/QSPI0 cl=
ocks
> +  of both wrappers and the video AXI0 clock.  It also consumes a PCIe 0 =
pipe
> +  clock input that the SM4450 controller does not.  Clock IDs therefore =
come
> +  from qcom,netrani-gcc.h and are not interchangeable with SM4450's.

[Severity: Low]
Is the claim that SM4450 does not consume a PCIe 0 pipe clock input
accurate?

In drivers/clk/qcom/gcc-sm4450.c, DT_PCIE_0_PIPE_CLK is a DT clock input
used as the parent of gcc_pcie_0_pipe_clk_src, and qcom,sm4450-gcc.h
exports the GCC_PCIE_0_PIPE_CLK IDs.  Removing that sentence avoids
misdocumenting the SM4450 controller.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-netrani-cl=
ock-v1-0-72194960bb04@krgm.moe?part=3D1
