Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697824;
	b=vB5gdnLvSvJHuFV2Q8V8D6P7Ch00pDL7CSAnqzgtE+taxdmsmR7sS1kCIsuwOu51AIWW
	 SGIsv1gH/opal9+jd1MefMvL2rybljJM0NrMz7BkGBQkxWYO0kpkc3/AvJwg9p7koqECU
	 XkKaQcWfyrv1ZQoMnRcY5oxbRFhqyzkX9xQ1OCFsxmVctQnqXifxdaeWAP2NL6qzitl3V
	 J425JWkk0kUY3uRvvZuyubdOiCotmqPwAgKYA0MDjzd08S4t8EARiQVwvOAOKeu/oEDUq
	 Neb05dYgyOzJgWBJ2HehL+vFNnSMQs0ajO09155Hah92G+ku+n4KZhx3mHiO1T2LBFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697824;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=2xYgwrNtLcW/Kaw+84iF0rPDOxmaAxKmjTltL25mD8c=;
	b=p0miWSsRe16+wOWmuOWVj4AScFw79ZQ9e6pZXQIC64Wb3eLWp5MlbwNdyX/DsZsa1zxR
	 SvsVl45W8CtIMROV2M+cu9EHdxv7YtqTo/kN3NWfFNcyAl1CtoKeNGGr2LOVyYNWDknZq
	 zNjP3cojXXsTqI1IW84/UbYkk3uQYdBsq/lKfbD66Z/SIdHl9w7cKcqzLx4oAfcbbJ+UX
	 UU6XrEhbW4LNozk1rfyZoCqBap37T2Fgh+v/nb5XhDqFosPxNtv6bLOZR/ykbGJO6941H
	 CKFw9zV5QBck96TS8mWzXQ0RwMbc0CPwlHc8ttv2i43wFTNKXcsUDknqjxq8inB3Scg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z2cisb9b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A32B606A69C;
	Tue,  8 Dec 2026 02:43:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z2cisb9b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9B8D1F00A11;
	Tue,  8 Dec 2026 02:43:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796697824;
	bh=2xYgwrNtLcW/Kaw+84iF0rPDOxmaAxKmjTltL25mD8c=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Z2cisb9bifobkSd1UgeyJPkkK/mFZaqjOSiqhOBjHieyvF0Mn8NzqRD8E7zPwc6eE
	 K0cBoEufprFrlpgao8EQTMS0N7Xj/aAFvgexGfj3atOnB6uy7QTCv1OuHEgoEYdJ9r
	 TiWPjR6uKh3IR7PC0jdpZ3THXS6UqSZWHSqqGqsjWw5uh+KAYNXrZK3yT1j7kXVpyp
	 bUQqoa7fYVHFDqDVqSGGxZXKyFQJUfxnp3Kx/UceY9W9aPz/MZbvmndKf0oxDSCwXS
	 DU5Yhg7XFcpCKC2A94Q6zCukW2FZwiEJw2us67Lpy2GD9uF0YFa16aPOTd2OqXdHJx
	 WneI+WkBVi7EQ==
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v17 6/9] clk: realtek: Add support for MMC-tuned PLL
 clocks
From: Brian Masney <masneyb@kernel.org>
To: Yu-Chun Lin <eleanor.lin@realtek.com>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, 
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
 cylee12@realtek.com, afaerber@suse.com, jyanchou@realtek.com, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-realtek-soc@lists.infradead.org, james.tai@realtek.com, 
 cy.huang@realtek.com, stanley_chang@realtek.com, 
 Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261124023558.4088635-7-eleanor.lin@realtek.com>
References: <20261124023558.4088635-1-eleanor.lin@realtek.com>
 <20261124023558.4088635-7-eleanor.lin@realtek.com>
Date: Mon, 07 Dec 2026 21:43:28 -0500
Message-Id: <179669780803.76296.4172928887148208379.b4-review@b4>
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=915; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=uYNnLseQAYOwQTxlLE8641nPg5k0oiciLrODBl6kvlg=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLF864wXXJ1O+FrZb2X7XF3vE+29N+r3FW/jbKO3jo3+
 fzbpWtlOkpZGMS4GGTFFFmW5BoVRKSusr13R5MFZg4rE8gQBi5OAZgIvyQjw++qrbxzrv8x3ff1
 bKLRiW08yzxusc7vP3U+bt6tjan3IvYx/A9dVbts9etP3JcPhk6022O5x3xSoKB3lbmR0y7nsqT
 Ht1gA
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

Hi Yu-Chun,

> Add clk_pll_mmc_ops for enable/disable, rate control, and status operations
> on MMC PLL clocks.
> 
> Also add clk_pll_mmc_phase_ops to support phase get/set operations.
> 
> Signed-off-by: Cheng-Yu Lee <cylee12@realtek.com>
> Co-developed-by: Jyan Chou <jyanchou@realtek.com>
> Signed-off-by: Jyan Chou <jyanchou@realtek.com>
> Co-developed-by: Yu-Chun Lin <eleanor.lin@realtek.com>
> Signed-off-by: Yu-Chun Lin <eleanor.lin@realtek.com>
> ---
> diff --git a/drivers/clk/realtek/freq_table.c b/drivers/clk/realtek/freq_table.c
> index 3446657a437b..bf3d46df20c8 100644
> --- a/drivers/clk/realtek/freq_table.c
> +++ b/drivers/clk/realtek/freq_table.c
> @@ -1,5 +1,6 @@
>  // SPDX-License-Identifier: GPL-2.0-only
>  
> +#include <linux/limits.h>
>  #include <linux/types.h>
>  #include "freq_table.h"

This can be dropped.

Brian

-- 
Brian Masney <masneyb@kernel.org>
