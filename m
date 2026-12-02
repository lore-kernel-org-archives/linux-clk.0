Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222189;
	b=WNTAIK82d6flp3YnFnV0XB+xdndbaROAPWnqMG1qH76Lbx5n+cjd4+MOoGdTeX3baf7I
	 cA37L0wNFAZlxJno1nLdJLWgx1kNrHfado/+9Hms3DuzaSWLXk2oAXDG+5vFlypWrrwNn
	 qlu+Xub9/RaXcoiRnVOpX3iDECSUAyoQ4jSChMNoBmavpc4R9pF1m5J5Z9abpibtRn7Gy
	 +G2lmTTFleO+ChD7FaCMDmJVC3u9cECotlMvqn+S9YX/aoJrU1gHJfP4yI6DWw98NKSvA
	 b1ciRu1SsMpd2HcEvqT2i4rxTuNbd96Fe8mtYKu8/T+RTCS5kjFdSpvin4qpqmlWFHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222189;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xoviq5u4X7e898J4mRBSi5uajZFQWGDUJ0SGbzTtLYc=;
	b=bOX/w02l/jf3/j4WKB14DbtzPV83hsz8XyXzU+RbJzUBIc8aQ7+Dd7i+3r4Jo3H57BkB
	 EOISBKg2pBSgpNlnv4famFDE05Hz8S6JLCMN2M8ZeGM5NLhJjvjkiNtmaN8T+UgxFhiyl
	 2F1PFK2YJd85rdsz8yD7hN/swb1kpQwid2atKK3dvA0Y5hK2wm6lx8R0aYtULBgFs1e6V
	 g3kB9dx2HfWU0yX6VpEHKNDIxKFSEm7ZpUFwc54ezcKM+rCAh/n8Z5AQz8Te63rgxuLeB
	 W9Gpgtn93AgIHb87teHKlogH5UO2UgIFn3OxRnPVy6qAp+bc14QYKade7iYnl+NOTRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oQ9BOt9I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBF6B606A32A;
	Wed,  2 Dec 2026 14:36:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oQ9BOt9I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 835C41F00893;
	Wed,  2 Dec 2026 14:36:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796222189;
	bh=xoviq5u4X7e898J4mRBSi5uajZFQWGDUJ0SGbzTtLYc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oQ9BOt9I30P1tdN9Ef4IOPNlaqBtzuCOZ6OyxteEKdnWW4KWmeDf09z2XcpMeRAtN
	 xGXOQYbTtQQIVkgxTlgA7/sFkDCPFTv3iAFsWYD6nVfEAhBrCDcMzcVJsE387fQjKj
	 50kgclZh+ZgM9CfVfHTaglQw4JWZKOwq/DF/4GCj8/i+Jmc/6/ztDuZQ/FTGZr0G8V
	 BPkmG3H4ZAXS8V3VD2Iw19EoO68y4UuJRJODT+i7B0QlVnS/u1lRtgMojRSEKeZETj
	 cmRoLZkmSImxFyqk6byMSB/5h3TM1PIxwIiyHuCEzoJNno99eQt7CejtGoxTG4AQEO
	 Q3NjnZ2/bqmrg==
Date: Wed, 2 Dec 2026 15:36:26 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Kyle Hendry <khendry@reliablecontrols.com>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Magnus Damm <magnus.damm@gmail.com>, Fabrizio Castro <fabrizio.castro.jz@renesas.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Wolfram Sang <wsa+renesas@sang-engineering.com>
Subject: Re: [PATCH v4 1/3] dt-bindings: clock: r9a06g032-sysctrl: Document
 reset cells
Message-ID: <20261202-elite-silver-coucal-ca87c7@quoll>
References: <20261126-rzn1-miic-resets-v4-0-4f73af81d779@reliablecontrols.com>
 <20261126-rzn1-miic-resets-v4-1-4f73af81d779@reliablecontrols.com>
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
In-Reply-To: <20261126-rzn1-miic-resets-v4-1-4f73af81d779@reliablecontrols.com>

On Thu, Nov 26, 2026 at 08:11:05AM -0800, Kyle Hendry wrote:
> Update the rzn1 system controller to indicate it can be a reset controller
> and add defines for miic resets
> 
> Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
> Signed-off-by: Kyle Hendry <khendry@reliablecontrols.com>
> ---
>  .../devicetree/bindings/clock/renesas,r9a06g032-sysctrl.yaml         | 5 +++++
>  include/dt-bindings/clock/r9a06g032-sysctrl.h                        | 3 +++
>  2 files changed, 8 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/clock/renesas,r9a06g032-sysctrl.yaml b/Documentation/devicetree/bindings/clock/renesas,r9a06g032-sysctrl.yaml
> index 26d94cedc871..70ccc315a10c 100644
> --- a/Documentation/devicetree/bindings/clock/renesas,r9a06g032-sysctrl.yaml
> +++ b/Documentation/devicetree/bindings/clock/renesas,r9a06g032-sysctrl.yaml
> @@ -36,6 +36,9 @@ properties:
>    '#clock-cells':
>      const: 1
>  
> +  '#reset-cells':
> +    const: 1
> +
>    '#power-domain-cells':
>      const: 0
>  
> @@ -56,6 +59,7 @@ required:
>    - clocks
>    - clock-names
>    - '#clock-cells'
> +  - '#reset-cells'

That's ABI break without explanation/mentioning in commit msg.

Best regards,
Krzysztof

