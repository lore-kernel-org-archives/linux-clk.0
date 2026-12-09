Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842289;
	b=rycjptGgyNCcdeXCrBLQH/0Dxo/vq6OdDJudQZNpkFLCrX3frP0CvU2vZaYzqDWdP3Bj
	 t04SMYlp26D+4nHYl908LV1H/wDLFEjcyEQZclvi5K4nueHIlYC9vwtnUCuqXDY0gwXnJ
	 5e//rWjfsFtGEW0kFJOOp5pAkWKQEyn8gbeCGnjeemjGFD+NYQuKtvXV7hE5hXVpForeE
	 2fUkICIXcG6i5BZsf4WSUUHCkQu6xgevYBdLveLOdr/XdT9A/gs61o0g1a5bmau6jC0qd
	 M6A07YyhxMS/jdAa6ctykihwRyoMFDSxMI7BC660RUDAIJ4udDnw9vmEhfKDNnaeU9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842289;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=abSW23gmhrUPpMmNiyNNSpHDwcOwKsX/3KV4n7IGnBk=;
	b=5F26fPJJV1X1TbcpGH6B8/l4PsTfeW3wah4gYMF5IY3jXaw21CqJnF+xGI5W0l6itqc8
	 e69Qhv5EXSL408Ch9FZUK1END/Xl2NxrExC4WHDlJg18x71Vu5vN9xPtFmmKRibd/2u7w
	 aSDKNrZq4zZmLuKdDIp3LNWTaSZc1Qk/pcsr0R1C1UV4C70LLlPUXAVqUsueGIVIA3SDV
	 CBAbdaFqg5kDJnbUzd4gDcFOHnK1oD7LkbR0sIMpE48LMwUyN2FwKYDup4vrMuRmxf/4V
	 S8hED/4SU57cSbsDgtSExgTYGikXuHpn8IToTFNq0DsETtxwOzrGXPxm8NdHIjLbqog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R0nFi2U2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AA68606A31A;
	Wed,  9 Dec 2026 18:51:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R0nFi2U2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09D801F0092B;
	Wed,  9 Dec 2026 18:51:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842289;
	bh=abSW23gmhrUPpMmNiyNNSpHDwcOwKsX/3KV4n7IGnBk=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=R0nFi2U2vkwiwTnoP28wbwKoXgkD/sDadchDxjep10HiecnCA8yqp+C/hA+UqGdPR
	 g0yMDEiNphpY2Z7OCfRoV6vCay/WU1gL4KvzVHtEyKHs3xZ9pfEf9O15Br7wrdoouE
	 13hdy1vkj5j+4cwEOJMFkonLkwceUpOSVpDwNFxFXGonaJnoSI8wS8793KIiwXzo1R
	 fAfZCh/7SzTiRYFEWIiJz4CbBU3V+9JXvplEQwttlfDrIf744k3W62ctdDktOPYasz
	 1KmlAjxxDWRIhKAfShrN0mMurP2iUTJP1+XN1t5ayuA1kBfkTKCRzH1z5kYEorBDP7
	 KLalgYxRcokWA==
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
Subject: Re: [PATCH 5/6] clk: ux500: Separate the PRCMU DSI clock
 implementation
From: Brian Masney <masneyb@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Lee Jones <lee@kernel.org>, 
 linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 mfd@lists.linux.dev, Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261128-ux500-prcmu-clock-move-v1-5-77c49daad1d2@kernel.org>
References: <20261128-ux500-prcmu-clock-move-v1-0-77c49daad1d2@kernel.org>
 <20261128-ux500-prcmu-clock-move-v1-5-77c49daad1d2@kernel.org>
Date: Wed, 09 Dec 2026 13:51:08 -0500
Message-Id: <179684226809.342551.9882599081770675951.b4-review@b4>
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=861; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=M6WAbWFC+jyW3K/PTF9CHjTRP+wzih4GcsIqE15CfyU=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLIlFytHFNw7NelkivbzlDKeyfMdpokwPdi47pTagYXzX
 jQrWJZ/7ChlYRDjYpAVU2RZkmtUEJG6yvbeHU0WmDmsTCBDGLg4BWAi6+Yx/NO+7lBwPbrqt0KL
 ehcjN/+dbw0O4Yl+goaMsWuEp+9oF2D4Z6F38OnSpuln8i9cCklW23VPd31sQqOXt+GqhPURy8y
 3cgAA
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

Hi Linus,

> Keep DSI PLL lock, clamp, output and escape clock programming in a
> dedicated implementation. Share the PLL rate decoder and divider
> arithmetic with the other PRCMU clocks without changing their clock
> IDs, CCF operations or DT bindings.
> 
> Signed-off-by: Linus Walleij <linusw@kernel.org>
> ---
> diff --git a/drivers/clk/ux500/clk-prcmu-hw.h b/drivers/clk/ux500/clk-prcmu-hw.h
> index 52fe9eb39c09..dcd437e2730f 100644
> --- a/drivers/clk/ux500/clk-prcmu-hw.h
> +++ b/drivers/clk/ux500/clk-prcmu-hw.h
> @@ -4,9 +4,36 @@
>  
>  #include <linux/types.h>
>  
> +#define PRCM_PLL_FREQ_D_SHIFT	0
> +#define PRCM_PLL_FREQ_N_SHIFT	8
> +#define PRCM_PLL_FREQ_R_SHIFT	16

The corresponding mask is still defined in
drivers/clk/ux500/clk-prcmu-hw.c. Should these be together?

Brian

-- 
Brian Masney <masneyb@kernel.org>
