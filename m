Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060830;
	b=SThHDblF1tuWmW+FJB9y4hb1xW68iwZu1ep8n9eAH/rZFKtXzuOwzmlGz2KUNum2ajm7
	 8yUUTNL6hAmOLyeIyKoOGqgQ5pZ3ulOOk0TrGenhg4TI1GHLghRDXDxh7ovuX/uY6heq7
	 Mjp6mQ5GPNWXTVUZmxxeS0ahlEUT7xs+Faxp93TIHQG4rtNDsQ/lKCFVHZC0TM2WFN/75
	 PyukxYwuRcgJIzR0CKFsNgCRwsXwhkc4xs+wJI7t802V6CtQ/DUO1a0W/aAcmMzgzMXcT
	 KnHpu9WnHjwtxjQnlcQXgxewlUCcCv6gVlsj+RYlxw83W/c1accAwuq97bMYT5vpuzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060830;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=jDXGfXqsA1mbbUNJSlaFtZJvR+IRTOfu/SkhXPOlCj4=;
	b=v17k0rHVuuObmHmTuKAMINud8WljCH3eIqJRPpqwPJ5nUCW+LwMqpaV6F5eeU5gSm1WU
	 rDV7U/DvWHiwWSeVCaf6HnBc1P6gkwEMiLbmXlx+o6eczKlHtlFotwWESuU9IKFpNNe4C
	 CKJwanBtdpYMHWcoL92hNJLPH2Ndfq0ASBWNXrEVyynSJ0Ari6tvwmrGVYHeXzzrOvdd5
	 urLZj1LQZXWbZhkKcQHP8nFvk2xNbRVde18oezRpynEOfWUO9eMs4fR+NzWJDCHrsZJh8
	 kJsmTahJCE0zvna5cJHIMAYXTrQLTAwxkNu7xvIENTRh6MuTj+lTfc5vX1auHJeoP0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HYldS25g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6647606A31C
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 17:47:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HYldS25g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BECA11F00896;
	Mon, 30 Nov 2026 17:47:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796060830;
	bh=jDXGfXqsA1mbbUNJSlaFtZJvR+IRTOfu/SkhXPOlCj4=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=HYldS25g7oS1az2SKuDZrqTIpNAn8t6sOOhj97strlG8d/5MLjVKFEnU2JPgc35WE
	 FUjfxlLZUaAeQfWnqFrfFSWUpFHP/cPVWHUcyZbbSpH6r5rAKUwo2fWFlrI/Cp0lPM
	 Pg1jU93dTzRT+7O7buU6m0hIh6O+OGYmo1Jn6pnRzRoBWOOH1OA9g6pBfv9tsT0Yuk
	 84k9itVvkVdEGgmo5h951AgMQmdE+BJfofLFq6Qd/9TtaaQgBYbPxbh0N1hkb5XHwb
	 agfhXzRYCDYN1guKSAvstUkH5A5ry9SzkwBXmjYrA+VN5AcLFgXaOLGvPbajL/U24E
	 3RrQMNOHN1NsQ==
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
Subject: Re: [PATCH] clk: visconti: Fix potential use-after-free of
 provider data
From: Brian Masney <masneyb@kernel.org>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, 
 nobuhiro.iwamatsu.x90@mail.toshiba, linux-clk@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261128-f81b700d6c-u18-0@mail.sdu.edu.cn>
References: <20261128-f81b700d6c-u18-0@mail.sdu.edu.cn>
Date: Mon, 30 Nov 2026 12:47:03 -0500
Message-Id: <179606082389.299249.15098794273623309345.b4-review@b4>
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=1246; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=QupjVShDCL1bnvLSd4NMuw3PO7DLUcBmnZTyBeDBPIU=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLJ5t81I+ehTmsRx6Nn1YwWTv7fMOeFdXHpmZdrDz9PZG
 NvKhJkzOkpZGMS4GGTFFFmW5BoVRKSusr13R5MFZg4rE8gQBi5OAZjIwnuMDKum/jITmjzr64yO
 pZ+X77FXnnJgU+mKK266dqwKbAGzK2UY/hlODOu5FlV82Vd5Un9gl37U6QU3k6+aFG+y0o7cHfP
 FghcA
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

Hi Guangshuo,

> Unbinding the clock driver frees its managed onecell data without
> removing the OF clock provider. A subsequent clock lookup can access
> that freed data.
> 
> Use managed provider registration to remove it before freeing the data.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: b4cbe606dc36 ("clk: visconti: Add support common clock driver and reset driver")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---
>  drivers/clk/visconti/clkc-tmpv770x.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/clk/visconti/clkc-tmpv770x.c b/drivers/clk/visconti/clkc-tmpv770x.c
> index 1e2e8d6437fe..df5196f11219 100644
> --- a/drivers/clk/visconti/clkc-tmpv770x.c
> +++ b/drivers/clk/visconti/clkc-tmpv770x.c
> @@ -347,7 +347,8 @@ static int visconti_clk_probe(struct platform_device *pdev)
>  		return ret;
>  	}
>  
> -	return of_clk_add_hw_provider(np, of_clk_hw_onecell_get, &ctx->clk_data);
> +	return devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get,
> +					 &ctx->clk_data);

The fix is correct however the & doesn't line up with the dev parameter
above.

Brian

-- 
Brian Masney <masneyb@kernel.org>
