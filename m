Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796103448;
	b=ORYMK8Tk+AF6aANMnE+x/h3vVyEwjg5Dwh1x5BJcyKFhCo4GjOFijj4RQ7I6rfWXK1W5
	 d8BTsGdQeROIj0MZiSi/3L5ic2iMghSk/ZUD1OOs6OVkZLaD0kHYZJLYihr2Mvbf+0KXE
	 1zsklz5rx7Wdi0oB1M1ykPBuK+0smVMTWMLTjsvHDWIVd9YjTD0bkvItVCzHdGZJq445G
	 aBe3hSN2dn/TmPPWxe/Q6QThhf0cbe/nyW/y4kO8VOQ/XhtHCcPPuC/7zwe37n5PPCHTR
	 hINwwpBotYaCDthqJAxzH/F+qih/XniMxAv3hcCcEEDLiUAvTvaXmFolgPkuhx/2b4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796103448;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=YriWC02yYsWWVD9BBmwCjUQai1D+KEkml73U1+bgTjU=;
	b=d3QmgqDI4JqZXFIC8QetASuw+RxmlE9a+UI3FI0gXYRSwjgy8wRyOa7MJi16igMnLscs
	 Mwf/dar2wxMDU5Y1GHIIG5IqTamOrvGd+XjhR2Al78GcMoeWRXA9AuXg9vWcRUc2uhIr1
	 AP8ivHmV7o9TfsJosUdy2c3CzZrEbgD2e67lC434SxWY3KTsfpsG5M/4Ios5AlbWBiwJ/
	 Ck/E5svpM9R6JAJ0H7m44XMK1V9STjybEudTkCrwe+Js2vjhDJUJzttXufJgPJgfYXZv+
	 pGzb9oSTdvtCKt9Wue6FQO87neaAb2xnorZHJIkU5pmp6nZND1vBKldJhjSqi/1Rslg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nMoYt5qr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 049BD606A327;
	Tue,  1 Dec 2026 05:37:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nMoYt5qr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77F9B1F000C1;
	Tue,  1 Dec 2026 05:37:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796103447;
	bh=YriWC02yYsWWVD9BBmwCjUQai1D+KEkml73U1+bgTjU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=nMoYt5qrtlleFty1V8qKHQwK2PjgOQN99OMVxXBkj1Lu2ZjwAxt4IMj3BaqdLTE76
	 Sues6vydBZ1NS/1gzclztLbat5yl7l85aj8pMS64U6LNZI5c+/HySGmExgxlcjLmRS
	 njKB3KzlSJ+7I3yB1RodBqQSEvWZrkL8EP/ja7ZwrHZDGm1wWZAosTlop7zfsizC5m
	 zsYq54Aiq6xwLBdhtlchhaiiBaqT56OCSs9yEnDBRnnMuBBl8DpXJeaUWKLvTPtgfl
	 3AOBxtyBLVrIuetAdK3+831ypsggsYBK4KFZr95kUCCy6I0s0/78MrRsXQa/BZbjZ3
	 Gd+r2wzy7DwTA==
Message-ID: <982cbcc4-f71f-4d0e-a77c-e9d741ae60d0@kernel.org>
Date: Tue, 1 Dec 2026 06:37:20 +0100
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/4] Add Qualcomm Netrani clock support
To: SignKirigami <prcups@krgm.moe>, Bjorn Andersson <andersson@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Taniya Das <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261125-netrani-clock-v3-v3-0-9b19d320f422@krgm.moe>
From: Krzysztof Kozlowski <krzk@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <20261125-netrani-clock-v3-v3-0-9b19d320f422@krgm.moe>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 25/11/2026 13:59, SignKirigami wrote:
> Add the RPMh clock data, GCC binding, and GCC driver for Qualcomm
> Netrani (SM7435). The implementation follows the existing Qualcomm clock
> controller infrastructure.
> 
> ---
> Changes in v3:
> - Correct the GCC binding description of its differences from SM4450.
> - Use PHY mux operations for the PCIe, UFS symbol, and USB3 pipe clocks.
> - Use shared RCG operations for the USB master, mock UTMI, and PHY aux clocks.
> - Add the missing GPLL1 parent to the UFS PHY ICE core parent map.
> - Keep the camera sleep clock enabled through the critical CBCR list without
>   registering a duplicate critical CCF clock.
> - Enable runtime PM for the GCC controller.
> - Use DT input indices for external clock parents.
> - Require the XO input for all RPMh clock controllers.
> - Reuse the QUPV3 SE5 frequency table between both wrappers.
> - Drop the Reviewed-by tag from the GCC binding because its description
>   changed.
> 
> The QUPV3 SE5/QSPI0 register offsets remain wrapper-asymmetric. They match
> the downstream gcc-parrot register definitions and are not a mirrored layout.
> 
> Changes in v2:
> - Define and require the GCC parent CX power domain.
> - Number all three GCC GDSCs from zero and add the PCIe GDSC.
> - Correct the six RCG parent maps, data tables, and parent counts.
> - Fill the previously sparse EMMC and video AXI reset entries.
> - Add both QUPV3 SE5 roots to the DFS clock list.
> - Keep the registered camera sleep clock enabled as critical.
> - Write the video AXI PMU-disable configuration to its actual register.
> - Use the common Qualcomm clock controller probe and configuration helpers.
> - Retain the Reviewed-by tag on the unchanged RPMh binding.
> 
> v2: https://lore.kernel.org/all/20261125-netrani-clock-v1-v2-0-9ef014e71737@krgm.moe
> 
> ---
> SignKirigami (4):
>       dt-bindings: clock: Add Qualcomm Netrani GCC
>       clk: qcom: Add the Netrani global clock controller
>       dt-bindings: clock: Add Netrani RPMh clocks
>       clk: qcom: rpmh: Add Netrani clock resources
> 
>  .../bindings/clock/qcom,netrani-gcc.yaml           |   85 +
>  .../devicetree/bindings/clock/qcom,rpmhcc.yaml     |    1 +
>  drivers/clk/qcom/Kconfig                           |   11 +
>  drivers/clk/qcom/Makefile                          |    1 +
>  drivers/clk/qcom/clk-rpmh.c                        |   22 +
>  drivers/clk/qcom/gcc-netrani.c                     | 2726 ++++++++++++++++++++
>  include/dt-bindings/clock/qcom,netrani-gcc.h       |  185 ++
>  7 files changed, 3031 insertions(+)
> ---
> base-commit: ef922b721a5e99348fc1f5801fdeb427ee14ee9f
> change-id: 20261125-netrani-clock-v3-72ba369d78fe

So you just broke change ID tracking FOR ALL your patches. Really, how
and why? This is somehow difficult to achieve in every sane workflow.

I have many more patches to review, so I will drop everything from you
from Patchwork. Please follow basic guidelines how to use b4.

Best regards,
Krzysztof
