Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796103801;
	b=sTNzP1DIl7o6yonrgl4OCwDIwvqP6H1oe0E5dCtTjGXV6YiBYa2m+/Q6kt/BssK6vhjk
	 Yen+HSr8r2udzPP5czBsF4qV8yXP22UGyHRpa0HM7hSLIHOvb5P50q2E4qqlhmE6DZCSZ
	 nbE9rBDD7XnDnY2Qet7sRfty3gFuhfLjrU64Xt7/orRyN6mKklG7fvZo88kpBqOf2OTV2
	 wAqg423DW+erEWKW3xImcubsNrElTQFzWMQyMC2wljgLt/s3XXCBVVJA5F93/68Pf5P04
	 kC1k9gHUufG0sUChWj9P4T1/iYWVVGdPoTYw84irSaOcB5NSFRJU8g3wlA0OiN/quTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796103801;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=D5NuMU+CZY5CB/vXNpiLLBiHLB5HueCjwytlbmBZEeA=;
	b=Cl5F5VA072GOlRhYlUXvnfYkTMRJnk53W1EY7yDlGv1J1l/csm3w7AO4m24a9ApRLOS3
	 hcGawKcc4OSWITrDoDz6rpIvjZMSejBILdTQF+XVbxp2ofWS7PbtnE7q5EyNJLUy/UxeC
	 pbyAynoPAVMPUYNB6KnTaGV3TLin8nQO7RtSB0hSs7+Vlok2KOJEYT2mi/mojQhfDBmvL
	 9P/+PsNnXhxeWi3gtZ3ysn9+9CaC/18+t7/tlV2/Dp5G2kNC1oELEd/7lhk7FHX9ObtGP
	 DXndl6StVex1ReWrxA3KVgyC6rqwcTjcTPO6Oki4+7eJFDIEgpEUpS5dMFW4wkk1PnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kc33CQjb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FADC606A31A;
	Tue,  1 Dec 2026 05:43:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kc33CQjb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CB7E1F00893;
	Tue,  1 Dec 2026 05:43:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796103801;
	bh=D5NuMU+CZY5CB/vXNpiLLBiHLB5HueCjwytlbmBZEeA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Kc33CQjb0tswtkHXXLi2gHCHhjp3d/3huHFCI2e1i3bB5ngCSWPfFoVezwBycGdSn
	 5FZBn5OZuqV3ulYU4WNdI/rg6o95tbHmic74T4yrZKHWgXSbtsOM3B0kBL8mVxbGM8
	 Y/Uoyvj9lGOsbpxZERS3ufhIwybeAOBavAqg6RpfJ8H0JidA5S7w79wgnLRgwhaucR
	 Bd4+Wvptf6yzp8Yuos7aUpmgiWmlEBVgwje1fvKbAFDEX+VREdQnAaNo5a4ejffLPD
	 lewDBoId9QdN8PtHb92tGBxugx0rev/4PSojKpxm1olS7NkSCubTba6vjooXf5eFzH
	 nk/uzOQxJk4Fg==
Date: Tue, 1 Dec 2026 06:43:17 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hikmah Gumelar <hikmahgumelar@gmail.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
	Abel Vesa <abelvesa@kernel.org>
Subject: Re: [PATCH v5 0/7] Enable front and rear cameras on Xiaomi Mi A1
 (tissot)
Message-ID: <20261201-deft-walrus-of-prosperity-38c4fe@quoll>
References: <20261127134507.125513-1-hikmahgumelar@gmail.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261127134507.125513-1-hikmahgumelar@gmail.com>

On Fri, Nov 27, 2026 at 08:45:00PM +0700, Hikmah Gumelar wrote:
> This series enables the front (Samsung S5K5E8) and rear (OmniVision OV12A10)
> cameras on the Xiaomi Mi A1 (msm8953-xiaomi-tissot), along with the required
> MSM8953 CAMSS clock fix, sensor DT bindings, V4L2 subdev drivers, and SoC/board
> devicetree updates.
> 
> Changes in v5:
> - Restore missing `select V4L2_CCI_I2C` lines across existing camera sensor
>   entries in drivers/media/i2c/Kconfig.
> - Move ov12a10 Kconfig/Makefile entries from the s5k5e8 driver patch into the
>   ov12a10 driver patch to preserve per-commit bisectability, and add
>   MAINTAINERS entries for both bindings and drivers.
> - ov12a10: Call pm_runtime_enable() before registering the async subdev, add
>   v4l2_subdev_cleanup() in the probe error unwind path, update the active
>   subdev state and return -EBUSY when streaming in set_fmt, add the 35 ms
>   post-powerdown delay when reset_gpio is absent, and match the initial
>   V4L2_CID_EXPOSURE maximum (3372) to the default mode.
> - msm8953-xiaomi-tissot.dts: Move `vdd_l23-supply` inside the `regulators`
>   child node under `&rpm_requests`.
> - Include base-commit metadata via git format-patch --base.

Where is the rest of the changelog? Or lore links, which are
automatically added by b4 (and then why aren't you using b4...).

Best regards,
Krzysztof

