Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984097;
	b=Khfbox7o46hNOL3QGnf2foCXH4HbTPFgvEVTerz9ayY4RB1aEkIDdnsPEspnvF2bwie+
	 jQTOSK1jC0bPo3VbRBsx0CWpDEpO+b25xOPPgX3JK4TZ8W3ZXIW4+rnZwb2s6PHQRWG0U
	 ZOzQHOpAJ6DbVPv5K4tB3Ikr3MQocFGDMrMt0V72zy6K1pdBw7a6lrdbylerEV3urrcxj
	 oLXUTbTQbWAfAq8RT6BZiH1mzb/iks7+E6RpsxeH2S4FSn6//BHwIz8KowDcryoMhnr8F
	 HkU+pmFXqFO9Lvn08gH3n40aVhHv24yCCkut4aWki8BbINz896Or3DE3AV3zfTGapoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=YbraLdmmfajiOyrkREfoMtek7A+WLufbXfXtb00uUZc=;
	b=s1tmPNuSnEr0DdeFQvsXvu60ayb9HgiCD1WRmhDCAOk4qF38zeHvp3ygZ8mEXhmbAK3R
	 xBYk47IsQycby+p/KqWNGHqC+Ftx7JPpEphUMDCI+yUmBiGt9ff6Ip/5kyjGqgv/QJZ47
	 kA7fbr8Nu4xkedhMdawtJdePIp4S3wrycx3TsTgAgongX0oa4/a+8YLXACOFe8zwCoPew
	 ocjY4UGZHIgRnSRleWosxnMygQFTUeKfs2G5FqYDOiwYSxZx2WT9aXcqfU+PxDa96JDNx
	 bWJl5YSFkWCzW8345bPZj21Zh7+tPfA3wwR6ne8yAKXmNBg0CAcWR8SrFINWWlSAQ2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cRx15Vl7;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6CE8606A31A
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 10:14:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6CE8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cRx15Vl7
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-492690dd5daso504324f8f.1
        for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 02:14:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796984095; x=1797588895; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YbraLdmmfajiOyrkREfoMtek7A+WLufbXfXtb00uUZc=;
        b=cRx15Vl7Y1gIO2LBxt2OnWdJz2eUtJpbWonvD5YSasKQFCR4fbhjKrkHY2FJWHPb2r
         8EsnV9v7RHPgR9cHS0/XLB4es8R2ksgpy5iDUYwTm9+jLJLUnrzVMuyZ5R2MG9S+Xwg+
         pD96M53nMTdt4+zf8faBoJv9N3x9aNy0DhLH4uWAaKSI1kDpef4n7qtLiybExZIRyJgp
         xITXRoHhmqZZxV++TwXLPqjeHTrwtnXV/uf2VvPVBOCv9gb/rQzd+beQ4wPkmQQ0WhzV
         KcmPCqCCTuckRp2QEJvhUrsRrM3w5YoFcra0j157WkRxj1xkUOJJp88Pkk7ly/jR5oiD
         Fvfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796984095; x=1797588895;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YbraLdmmfajiOyrkREfoMtek7A+WLufbXfXtb00uUZc=;
        b=T1pOqc/JhXsDu5DCz0UMMILhwqcAiAGIAPXvTCr1/6kQR65oJ8euVWYYiOVT01rQLS
         ahsLwFmi0M0d0ydW6G59kK/PFoc3ERvWoJUZYomRgO0MebwWGOxsnJEvwIpgqubx0TqG
         tjHu3XUWFSfZjlYHdbUn0T6qmbXMDp5S32cKQuWfcnKPeiR0mX6QBJkNtTk5e0Z6VEPR
         FdvohJbcHioxOVhJKnsfyzhvfmiA+E6g/+1Gyu9LyiDq17ECskM4gcCbVqPlAsMtSEbL
         z0ohSseV8Ypne5TazC/pzzs+cW39eOIhxTwuzI2cycve6SiT8GOAY3AScajCRC70Q8Hd
         NocQ==
X-Forwarded-Encrypted: i=1; AL+hErHVETKhiBO4+6PIy7lep5PbKPop2/smUb4CQLK2Smwga+qu1Gq9yJjeF2G2SBlK/MoH/X45gFIPgBo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCiL5pGN7XQjHhQE1RqC8MWHwzCzMYz9YNlQfwDnb46a4abodA
	0fw8C79iy1KsVBRXvVY2b09Jm5m8zYiDjsPyxIY0zUs3j7J3VhZAL0+MjikRBuVHgRg=
X-Gm-Gg: AZFdTZe7aqkGBBbKkf5Koaa7tMEzNVtzkqjlISx8ywVTZhSTf21Yjq8iRm6AlWymeII
	TTJl6QtHsrmCsxCLZxVvXu8eEKWbYGomlzyy5jo3Xlg46FJgEKRpN+UdTOLNQyS+wHBX1M1Wt+M
	9CfcoSDhu0beg9w+1unmWkepZ10Ccwbi+0wZWTdMWPDmK2aALVCLal2JoApi92fXNgZF03MSQVc
	U8wDNAkNcFQOMgrwqWljKlFCf6yNSmt6Svr4BHzkRXqRImaPpNZfasEodTAVjqtf8cwoXVxJSbM
	C+N4VfCMGB7q+UF7U5iXjAPXvJhcyWri2P22os0RWb8AJQCVEz4+ucw47Da7O7LG7H03jAr3ACB
	i073f33UqStIbdpS7UP5UFI+cNCwNNmCLbxQE4cSQYFji2qdHxPc4EFvteL3J6/nJUNogIbTnD+
	TV54XxgEv7kouh6XNjpsW3FOubjUTYtkq65Bgth0kug0A4TB1MPs2L9SUi3s3gGW6++a618xvgw
	FF7hmM3ISWtm0dLGDP+NT7ytlS+EBJvIHXGdPeYa9TxFiBMUfd+seY9VGFS19M0vt3pJLU19mhq
	pWiL/YIvihZLuP8YkR+faHsMsyIah39WWYl1L8Q0pT5Ves6D
X-Received: by 2002:adf:e188:0:b0:4ac:5eed:1d62 with SMTP id ffacd0b85a97d-4e33e2bf215mr3438764f8f.10.1796984095260;
        Fri, 11 Dec 2026 02:14:55 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7af27sm4015368f8f.26.2026.12.11.02.14.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:14:54 -0800 (PST)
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
Subject: Re: [PATCH v3 1/2] clk: Skip parent enable when reparenting
 unprepared orphan clocks
From: Jerome Brunet <jbrunet@baylibre.com>
To: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Brian Masney <masneyb@kernel.org>, 
 linux-clk@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <20261210-clk-orphan-reparent-unprepared-v3-1-2dc7eb023221@gmail.com>
References: <20261210-clk-orphan-reparent-unprepared-v3-0-2dc7eb023221@gmail.com>
 <20261210-clk-orphan-reparent-unprepared-v3-1-2dc7eb023221@gmail.com>
Date: Fri, 11 Dec 2026 11:14:51 +0100
Message-Id: <179698409181.4130260.5996822866646375809.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3914; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=GFxSXhTak9nWpuzc+V2DLEStnI1OVVFSB8Xp5h8JXWY=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNnSZ2U5dpo2lV7rfmXa4vLyw9G047uvyRpffPfS8Pckg
 /P5W6PWdZSyMIhxMciKKbLUcFeLv5PU+jJrus5tmDmsTCBDGLg4BWAiHu8ZGTZLLi0Q6Wo3uup3
 1FupPok3QDzwV6m2+pSVh2tYJ+tcfMjwP4/zyYLE/GsTzJbfP+stOGN9n7v5nG1VJsHFPXGpR3d
 7MQAA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

> Commit 99652a469df1 ("clk: migrate the count of orphaned clocks at init")
> reverted commit f8f8f1d04494 ("clk: Don't touch hardware when reparenting
> during registration") so prepared or critical orphans migrate their
> prepare/enable counts to newly registered parents via
> __clk_set_parent_before() and __clk_set_parent_after().
> 
> When an orphan clock has prepare_count == 0 and carries
> CLK_OPS_PARENT_ENABLE, however, __clk_set_parent_before() still calls
> clk_core_prepare_enable(parent) and __clk_set_parent_after() immediately
> calls clk_core_disable_unprepare(parent), even though
> clk_core_reparent_orphans_nolock() never invokes ops->set_parent() and
> has no prepare/enable count to migrate. On platforms where a parent clock
> is active from the bootloader (e.g. continuous-splash display paths) or
> lives behind an unpowered domain during probe, that redundant enable and
> disable cycle needlessly toggles hardware state during registration.
> 
> Only call __clk_set_parent_before() and __clk_set_parent_after() when
> orphan->prepare_count is non-zero; otherwise update the software tree
> directly with clk_reparent() under clk_enable_lock().
> 
> Fixes: 99652a469df1 ("clk: migrate the count of orphaned clocks at init")
> Reviewed-by: Brian Masney <masneyb@kernel.org>
> Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> ---
>  drivers/clk/clk.c | 24 +++++++++++++++---------
>  1 file changed, 15 insertions(+), 9 deletions(-)
>
> diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
> index 673eac47450b..3fa273900efb 100644
> --- a/drivers/clk/clk.c
> +++ b/drivers/clk/clk.c
> @@ -3950,16 +3950,22 @@ static void clk_core_reparent_orphans_nolock(void)
>  	hlist_for_each_entry_safe(orphan, tmp2, &clk_orphan_list, child_node) {
>  		struct clk_core *parent = __clk_init_parent(orphan);
>  
> -		/*
> -		 * We need to use __clk_set_parent_before() and _after() to
> -		 * properly migrate any prepare/enable count of the orphan
> -		 * clock. This is important for CLK_IS_CRITICAL clocks, which
> -		 * are enabled during init but might not have a parent yet.
> -		 */
>  		if (parent) {
> -			/* update the clk tree topology */
> -			__clk_set_parent_before(orphan, parent);
> -			__clk_set_parent_after(orphan, parent, NULL);
> +			/*
> +			 * Migrate prepare/enable counts (e.g. CLK_IS_CRITICAL)
> +			 * for prepared orphans. Unprepared orphans reparent
> +			 * directly so CLK_OPS_PARENT_ENABLE clocks do not
> +			 * transiently toggle the new parent.
> +			 */

The change looks correct overall but the comment does not really explain
why skipping _before() and _after() is safe (the fact ops->set_parent() is
not called). This is the kind of details we are likely to wonder about a
few weeks from now BUT ... maybe we don't need the clause at all ...

> +			if (orphan->prepare_count) {
> +				__clk_set_parent_before(orphan, parent);
> +				__clk_set_parent_after(orphan, parent, NULL);
> +			} else {
> +				unsigned long flags = clk_enable_lock();
> +
> +				clk_reparent(orphan, parent);
> +				clk_enable_unlock(flags);
> +			}

Rather than adding another branch around __clk_set_parent_before()/
_after(), this loop could stop using them. They are built for a hardware
parent switch: keeping the old parent running, holding the clock on
across ops->set_parent(), and CLK_OPS_PARENT_ENABLE. None of that applies
here: old_parent is NULL and no clk_ops are called on the orphan. Only
the orphan's counts need to move to the new parent so something like this
might do I think:

if (parent) {
	unsigned long flags;

	if (orphan->prepare_count)
		clk_core_prepare(parent);

	flags = clk_enable_lock();
	if (orphan->enable_count)
		clk_core_enable(parent);
	clk_reparent(orphan, parent);
	clk_enable_unlock(flags);

	__clk_recalc_accuracies(orphan);
	...

-- 
Jerome

