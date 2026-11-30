Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060022;
	b=qg7kl2Fev742tSP9l9hOaFOTCHtFcKcV0ZlK8RXab3m/xbb5aYMMq5RSpGDerXCAzitU
	 mEOS/MCPMVrVWb19qESFxb2Nt7v55a8aNR9QzXpADxYM9UiiEAfm2jal/M0GMOaCaPCwF
	 Cfxf3UhBd3ugNjuiUOrJMOH9C+m2CJU1uLr2fbotbHo6IhrwB+VfP1BeZmhfP0HIOM7UY
	 H201qy9e6J1k6WDBdGMnmezhEYzrGRjo4yk2737ZHxC0o4AYIYnHs3a0K+xcwtL5AUyWB
	 wxJ1SFSN+mPWM4vrN/a9yWOHV2WT/APiI+4EzVF+AbGNw/iYwLJrM8z4K5AFzwVokiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060022;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=2leZhbKUSaWKsjsDrzELV5ryhe140BzqNF3vMDx9Ojc=;
	b=wQBUQl5KaW3GdtGh99CGYjX9+hWf0T72vj3CSGwzFBftarGgVpJkDockuNtbT5wWZ0Dm
	 HUkf1Z570t23VeQoEUZHJjSCyG/+O4IYvLQ94S0KkdpNJN3F6/53c4yuUF3YehtTkj+yK
	 0vvuuFK0lzE+moYr1XGQkAOV8PeB6j8GIhS9mdbSdLAYDVs6D0d+uBaIbNH9J/dl1Fq4z
	 YA/LznOzI6Tiax6zNAu2x1IX9GEHTFkizjP+xjoJKfmGyKgbo3aE3VyjiROX0/V3feb0a
	 vASKww2SObOjaEc/Q4/eqm+HH+OHXXw113LfQoOds9rRSuaW0SjkuaTS+NOnAdlK+Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FxHZszDl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6A68606A325
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 17:33:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FxHZszDl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B28E1F00898;
	Mon, 30 Nov 2026 17:33:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796060022;
	bh=2leZhbKUSaWKsjsDrzELV5ryhe140BzqNF3vMDx9Ojc=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=FxHZszDlX+3owvEIHzG4Gngu8g3+qq7nyC0Kl8A7sRMJbAxaZyDzq3u/YRIj6GcAs
	 frd/59fGFQdQwaeGaUr+jDGwKvu7SWQrBYGhlpHhLUsOj7dKN1qN0cHqevyxhaBaXX
	 YLTLAzQidRQf1SiU+FcVvc0VW2A8rAExNzr2rG/BkWCkrOqr1e1buj8ml4TVvfAnCR
	 QO5gPOwq1ZBL4tdg14l8g91QYgVYJT0SCMaJRyBAa1Ev2J9xS+TEzjn9KIDcQAaq2v
	 xM1kZeGO6pqpzRQMX278CN6PPt/lcjrLrC74aifBWb4pnY9JT5EsDdRPmT7oK9H/+5
	 LfB9RMyOAT+TQ==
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
Subject: Re: [PATCH] clk: milbeaut: Register M10V clocks on the early
 controller mapping
From: Brian Masney <masneyb@kernel.org>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, 
 sugaya.taichi@socionext.com, orito.takao@socionext.com, 
 linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261130-7242f82796-u11-0@mail.sdu.edu.cn>
References: <20261130-7242f82796-u11-0@mail.sdu.edu.cn>
Date: Mon, 30 Nov 2026 12:33:36 -0500
Message-Id: <179606001666.299249.14045295795337339199.b4-review@b4>
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=970; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=Y1gliIdQEgLecafak7xywpQ26Z1xf2BDuXUzfCKWU7M=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLJ5NxeK9BnHek75dONDot3v4P6YyCvCN78HHNizfYNdX
 s1UzqclHaUsDGJcDLJiiixLco0KIlJX2d67o8kCM4eVCWQIAxenAEwkPY3hf7z4Of38i0s95kTf
 rgwJNeScZL+q21GyN/3inQKNb+xMEYwM/UuuheTbqVydohpzMlfq/+qDBc8Ozz2b8L506ZSmXUk
 OXAA=
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

> The M10V muxes and dividers use a platform-managed mapping, but are
> published on the permanent timer clock provider. Unbinding the platform
> driver unmaps registers that the clock operations still access.
> 
> Register all clocks from the existing early controller initializer. They
> use the same register block and only require the parent clock name. The
> provider and the mapping then share the lifetime of the timer clock.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: 6a6ba5b55a72 ("clock: milbeaut: Add Milbeaut M10V clock controller")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

I think this is another case where "suppress_bind_attrs = true" can be
used since this is a builtin_platform_driver. We are trying to keep most
clock drivers as platform drivers, with the exception of the few clocks
that are needed for the system timer.

Brian

-- 
Brian Masney <masneyb@kernel.org>
