Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796956785;
	b=zNkES9ZuaYipV74i1LYY90u0az2Ww1bo/k417N7m1FaebMfHMWwPP6qJvjRhOc6bHbO6
	 2OPSvDbOvnjgPEyAiAXjFx+wFlxRwpN3+zVMKh/02EoETtz3cl8FTp/3h7MXo50YZfgv2
	 P6bz2HXmXv14v9AZ0u2lrWaHQmgipEmnJweSnLKTmvujQ7oJfBQkV/sOT51hgDoCR0bAo
	 7STEf9/pqQDeyk3LrKfm/kUHoWbL77lA/kyriOSfYK06h6p+LxDtJ5lMiBRjiUOLd7uNp
	 9ALKT2FMV40q0Tk7hgh3XwK8al1ZiMUsV007RcBkr6Bvo4seIV9X2uJXx6uejxoge4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956785;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=B+wDTIEHCAcfP6RZIojeOZWqFJg+Dmp3QReIn0NvlYc=;
	b=L+HB9LCcB0M1VP5WMShs/obuWN51hC5zlTgzZlMdEYQeZdziW6N/Dt0SDp1eKFklCYFM
	 VSzNKVrqfxa9r94IH/3bxqAocv+rpfZKRb0rePtczYdVRFVeaP26oyOZmUIlecfjq1BEb
	 O6uPk5ta9wBGiEXTi30VC5/v7YTm6XFt9/2JMXK0XQq/TjKSvB8Ybf7ntFJ+aeQ1tPAlD
	 v4+9J0S7iaAusWqNH36oRus8uea9hQc1ItszQ+QzeGAW7u77K3FWIBpzWkCB+3rEGunz+
	 EDrtWob+gVyUdlo8NB4GJe1gWJSXJV3CE4U6TE8jYCfJCdYU6AazZ2rs5e6TsEwDOeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n0qHlKnm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1DC5606A31D
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 02:39:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n0qHlKnm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F20E1F0092B;
	Fri, 11 Dec 2026 02:39:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796956785;
	bh=B+wDTIEHCAcfP6RZIojeOZWqFJg+Dmp3QReIn0NvlYc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n0qHlKnmkKWAR3Kn/amrFdQXE4Jl4DeVHlcMqzwlI0EJNObrx/Oj3WjtVZ+hmDz4g
	 TRkgC+mhOAdRTGw1cBpEeHoIzGlYviLqpLUiWy73/o2RBOtekNgvQMl9Z/hw7PkJ4M
	 Hf6hHS26xH0evi5znMv+aUT9TaX3av9TfJI5Dwc5u+vaSFA1NbLLyDTKpy2jA5N6XN
	 74+aXqFQ66bI3JRQa6NFXDET0R56bbsFfdK8+E5EjctY1BTCwUoRz5X7Ys3ENTO5v8
	 /YLAOxqKwH1PJPeXL1JVZIdZmILwXT8Ns9EHtPBucg1WBbCssE1FkLaPK9t3Jco9Lr
	 500nQqFE9vDaA==
Message-ID: <sashiko-outbox-262390@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] clk: renesas: r9a06g032: Balance PM clock list
 references
Reply-To: sashiko-reviews@lists.linux.dev
To: "XueBing Chen" <chenxb_99091@126.com>
Cc: linux-clk@vger.kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261211022903.188410-3-chenxb_99091@126.com>
References: <20261211022903.188410-1-chenxb_99091@126.com>
 <20261211022903.188410-3-chenxb_99091@126.com>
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
Date: Fri, 11 Dec 2026 02:39:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: renesas: r9a06g032: missing Fixes trailer for PM clock leak
  fix
--

commit 89167a1f8c34ebb0359fc2cf2ed9a8b7d85da0d2
Author: XueBing Chen <chenxb_99091@126.com>

> clk: renesas: r9a06g032: Balance PM clock list references
>
> r9a06g032_attach_dev() calls pm_clk_create() for every managed clock.
> Each successful call takes a reference to the device's PM subsystem
> data, but r9a06g032_detach_dev() calls pm_clk_destroy() only once.
> This leaks references when attaching a device with multiple managed
> clocks, such as the RZN1D-DB USB gadget controller.
>
> Create the PM clock list when the first managed clock is found.
> If obtaining or adding a clock fails, destroy the list to release the
> reference and any clocks already added.
>
> Signed-off-by: XueBing Chen <chenxb_99091@126.com>

[Severity: Low]
This fixes a PM clock reference leak introduced with clock domain support.
Should this include:

  Fixes: aad03a66f902 ("clk: renesas: r9a06g032: Add clock domain support")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211022903.1884=
10-1-chenxb_99091@126.com?part=3D2
