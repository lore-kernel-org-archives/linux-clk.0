Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390188;
	b=XJuHpXlN75llu+vvYyhsDKPQet8v+lBPR77ngmGPvPKRKUoF5sA4reUxvCRqdJBFXPc9
	 aqCe8E4mPA3DdbGxagVzN9UNq53GiQzWP+AL7SXc6dbhj+yXqYiQP4/YtRb5tZ0zoPTxq
	 0PbWhG/QFbV0SXiow2RcdX5uXscFRSaVQVR6WrrHXboMIjpB9kq+23lf8N/etqEGzNxjm
	 lxouOumb4UP2QjDo2iCVMD5Yter+FiAhpNKl1DyGhwzX10J05ooZxTPCWMzQTena7snQS
	 inuR7NlsbKBMb2V03MCza3L04UV1OP1dYi/tOdXVi1IJRwlig7EJN++wWfGEEZE6Yxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390188;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dOTnnfvl9m30HdAdkYxTW9AeeBfN2g9AQel43JbYQBo=;
	b=fKIFGBAMceJmDmgfT1nWX9XHvaEyxJtn6YWiJrAJeaPwt+5PScQ/1/rF/T/vc+dV260w
	 CXD24xYrieGOuweiCD5kUa7X6YVZ5VXqbX4thLqapQZMR/cYS6ZsgNcg9ELCYEAJGdw3v
	 75QhfnjUHKwN61185SiFmqrSn4E0Aa8wqaycI8AVpRAIgNsvu0SAnNr4a7Zq+xN/Zpyhz
	 lcz/mMhc5rcUbC9nvqF5lp9ndb4qflhnTpHLYCCZIC/BXpKgX8rm9CwusNQ9QS2Uk+0Ut
	 B3etXW4UrutRGYxf1irycq9RBa6SQqoNHcWhl3F2mUNI3E8Gz2cZLcyY584IN6dGlDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fev8/LL9";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43A88606A322;
	Fri,  4 Dec 2026 13:16:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fev8/LL9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82C501F000C2;
	Fri,  4 Dec 2026 13:16:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796390187;
	bh=dOTnnfvl9m30HdAdkYxTW9AeeBfN2g9AQel43JbYQBo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fev8/LL9oF7FhWvPRe+VJ1CbJF4WgcDpJ/iXV/mCSraXvsEwWWH9/tP6h2L8YFStV
	 anNtUkv+alMhqWgEUHJwot3tnaZAcZ2WZstEJWNXL1p7XKrJ2817vZThlFEAP9rxWU
	 BgEQumc5UqpUK4MZD2gc6L4FP+NMGmrJfsxWVfXlB7P/jzuWWbo2nxStGr2h4ngYbN
	 M8u2XucShetB28vTPA0C4x6HBx0526GMz0/fAkD3Impl1O4L4ocSRaXR5smI2PdTAQ
	 dQQiVQWjWOq+yHMZEhaXBQ1JzzzdltoncIo0YjhyZCg+RKyukvCJQHf+ARdVC/Y5By
	 M9M6KwoYn2sXw==
Date: Fri, 4 Dec 2026 07:16:25 -0600
From: Rob Herring <robh@kernel.org>
To: Alex Elder <elder@riscstar.com>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com,
	krzk+dt@kernel.org, conor+dt@kernel.org, p.zabel@pengutronix.de,
	andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org,
	arnd@arndb.de, gregkh@linuxfoundation.org, daniel@riscstar.com,
	mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
	fabrice.gasnier@foss.st.com, alexandre.torgue@foss.st.com,
	marex@nabladev.com, changhuang.liang@starfivetech.com,
	linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/4] dt-bindings: toshiba: introduce
 toshiba,tc9564-clock.yaml
Message-ID: <20261204131625.GA2353294-robh@kernel.org>
References: <20261201160810.2422466-1-elder@riscstar.com>
 <20261201160810.2422466-2-elder@riscstar.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201160810.2422466-2-elder@riscstar.com>

On Tue, Dec 01, 2026 at 10:08:06AM -0600, Alex Elder wrote:
> Define the binding for the clock and reset controller present in the
> Toshiba TC9564 SoC.
> 
> Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> Co-developed-by: Daniel Thompson <daniel@riscstar.com>
> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
> Signed-off-by: Alex Elder <elder@riscstar.com>
> ---
> v4: - Reset IDs are now defined in a separate header file
>     - Clock and reset ID symbols now have a "TC9564_" prefix.
>     - A missing space in a guard #endif has been added
> 
>  .../bindings/clock/toshiba,tc9564-clock.yaml  | 74 +++++++++++++++++++
>  MAINTAINERS                                   | 15 ++++
>  include/dt-bindings/clock/toshiba,tc9564.h    | 26 +++++++
>  include/dt-bindings/reset/toshiba,tc9564.h    | 24 ++++++
>  4 files changed, 139 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
>  create mode 100644 include/dt-bindings/clock/toshiba,tc9564.h
>  create mode 100644 include/dt-bindings/reset/toshiba,tc9564.h
> 
> diff --git a/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml b/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
> new file mode 100644
> index 0000000000000..0f55d18c61193
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
> @@ -0,0 +1,74 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/clock/toshiba,tc9564-clock.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Toshiba TC9564 Clock and Reset Controllers
> +
> +maintainers:
> +  - Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> +  - Alex Elder <elder@kernel.org>
> +  - Daniel Thompson <danielt@kernel.org>
> +
> +description:

Paragraphs need '>' modifier to be preserved.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
