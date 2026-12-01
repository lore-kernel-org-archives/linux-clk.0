Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796143775;
	b=WO1fu7U16I+r8tX0dNspZ+gq1mJxfBL1sxJIhawGwbZWALxzBvKGd2pcdUlPjd04l1AS
	 mZG3a1jUWLSZ7YcI15BFwuAoV5f3xUIDnesPENXGPIpT8mL+sTqsecX7TvVLZq24ROzfI
	 HpLGVJHeNwVThYce5JbI+nlI9Hae/d39bi6ENPd6RQRsPzBF2eu9Wpz5eCS/jQRqlL0IF
	 FIffO2bQpY1p6w4lpJK4/Hfhz+DSnBLKTbLoW8NulPCE2nnLxFKhagyLyuINj3ARdRo35
	 iHjJ4P19a6jj9Q/YEBQEtf4yIDufUfsZNFQVePxdEWOzPbHhstUkk6MZihYHW0qqpWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143775;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=jdY5zd7JYHjZxgqgN/GhOk4Q2r3jZMyJAb9+8hQ5Xck=;
	b=aa/JBsF3N3cxdoDH+u95/AilQfVeowkbLJyyEN+1mtzdSNUPpdg6hSFZXTqKf4/Lh6uk
	 8eC9HkMAJ1Ymes2xdO4t2/dfJpgX5iK1Pk2m7Lfx4iVVsmiMBY8YmAgQA20sLor23j2vS
	 +WGlGiivifh4fwo/qruePEFfLSBmupen+c8DpZ3D9j80R0YGCVyGABVDjgQHm1jXub8tm
	 O3SKZqAbJ7UszyrJXlFQ9AhcbfzhnqH4dqpjTOokX86OGiHB6yjdvSlGjUguF+R7P+Dzs
	 7xQqWvzzgkuvC4iP2FOTHLdBYDFoXidxtZdwetsT9z3BM7OvnQ7h7uLodTS8ZZG93uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Us7Qo5LN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CEEF606A31A;
	Tue,  1 Dec 2026 16:49:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Us7Qo5LN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 535031F00899;
	Tue,  1 Dec 2026 16:49:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796143774;
	bh=jdY5zd7JYHjZxgqgN/GhOk4Q2r3jZMyJAb9+8hQ5Xck=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Us7Qo5LN3pHBo73uwxvYEKQ8xyGYRSLPrOLO22kEvepZA18sg46WtUgsPzmFDX1we
	 Nsc2ESxt+q8b25kMWQnQTx+lRTh6issOaaobbIMerToZiXsoBNb1DqOnnfFusXH601
	 DM325bf8faTUiHnxEWJeTuFqiiqEua3155oAlrUj6hMqZ40yfyTtn+0FCh52Lp27Jz
	 qq8D1oOvvgdVcu9R+/hmauH3414JY6jVXOLCpLAj8YyUL0jaIxJgoZHExFHmiWyyiA
	 zK/PmenIJ7XBIWiEmIFw2jb7tS9keSit+xQD1kQBD+wyJn41YoyCzkvAbS6x9pJ+hv
	 WpdpAMNEdIEyg==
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
Subject: Re: [PATCH 1/2] clk: stm32: add support for a parent table in the
 muxes
From: Brian Masney <masneyb@kernel.org>
To: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, linux-clk@vger.kernel.org, 
 linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261127-ups_mp13_clk_rng-v1-1-86bef8c05ce9@foss.st.com>
References: <20261127-ups_mp13_clk_rng-v1-0-86bef8c05ce9@foss.st.com>
 <20261127-ups_mp13_clk_rng-v1-1-86bef8c05ce9@foss.st.com>
Date: Tue, 01 Dec 2026 11:49:24 -0500
Message-Id: <179614376442.410917.2485422085660533165.b4-review@b4>
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=2052; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=+e4qO/IMO9G4CSrhZzaEZn5Xfyr/wSzMS0v7f9E0Zic=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLL5fk1t6Qt7x+iqpudeffWG9tp/keqzRdLTazqUDQTvd
 +8/PuV3RykLgxgXg6yYIsuSXKOCiNRVtvfuaLLAzGFlAhnCwMUpABNpC2b4p2H8LLmuKoX5Xcb1
 9dwOgpZi9xS+xL5iKrjxag4/w84kBYa/YnmcGw48Uj4hyvDR9ZNHgM636fvPnYyM6jxXWtbUtj2
 OHQA=
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

Hi Gabriel,

> Some muxes have values of their selector field that are reserved and
> must not be selected, so the parent index can't always be taken as the
> register value.
> 
> struct stm32_mux_cfg already has a table member that is not used by the
> muxes. Use it to translate between the parent index and the value of the
> selector field, as the generic clk-mux does. When no table is provided,
> the behavior is unchanged.
> 
> A value read from the hardware that is not in the table is reported as an
> out of range index, so the clock is seen as an orphan by the framework,
> and setting a parent index not in the table is refused.
> 
> Signed-off-by: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
> ---
>  drivers/clk/stm32/clk-stm32-core.c | 35 +++++++++++++++++++++++++++++------
>  drivers/clk/stm32/clk-stm32-core.h |  3 ++-
>  2 files changed, 31 insertions(+), 7 deletions(-)
>
> diff --git a/drivers/clk/stm32/clk-stm32-core.c b/drivers/clk/stm32/clk-stm32-core.c
> index e921c25a929c..2e42ff17ad3d 100644
> --- a/drivers/clk/stm32/clk-stm32-core.c
> +++ b/drivers/clk/stm32/clk-stm32-core.c
> @@ -9,6 +9,7 @@
>  #include <linux/device.h>
>  #include <linux/err.h>
>  #include <linux/io.h>
> +#include <linux/limits.h>
>  #include <linux/of.h>
>  #include <linux/of_address.h>
>  #include <linux/slab.h>
> @@ -105,11 +106,20 @@ static u8 stm32_mux_get_parent(void __iomem *base,
>  	const struct stm32_mux_cfg *mux = &data->muxes[mux_id];
>  	u32 mask = BIT(mux->width) - 1;
>  	u32 val;
> +	int i;
>  
>  	val = readl(base + mux->offset) >> mux->shift;
>  	val &= mask;
>  
> -	return val;
> +	if (!mux->table)
> +		return val;
> +
> +	for (i = 0; i < mux->num_table; i++)
> +		if (mux->table[i] == val)
> +			return i;
> +
> +	/* u8 return type: report an invalid index (>= num_parents) */
> +	return U8_MAX;

You can probably simplify this with clk_mux_val_to_index(). You should
be able to also drop the num_table field.

Brian

-- 
Brian Masney <masneyb@kernel.org>
