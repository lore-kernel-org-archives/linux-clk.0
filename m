Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036748;
	b=FAV2NJeIfT2Q1FcPkMDAxtEXxRMOi71S8XJoXo2BjVFLVvGjsfuwl/vE4BHUGaTgXFfA
	 cKWYvEc9/wHab6oGit/DBxqoqwo/ZYB2tsZaHKBTu+ai7D+lDEHq/vmvof/jHLWNRJD07
	 GEb2HmV2clkMPzAYcv2BUNqbnMJ4XbdNceR2TZ7lDAE5A2DEAieaP5CA/YzZQbc5cZO7e
	 tITxSFTGef7J+9x9NVIca3QvVnbEBXeQJtHL+lkroM2IDyxgx31BSiVv2+gXF0rVuBvQa
	 xedAWZbxzBKJkwqOMASvrIBEl94GdZqqlcVlBUUMJu/60kbiHN8cqBtUr4PaXTFQHfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036748;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=bxpM2rfXqeU7j69cRr7rgHdoREAb+ECu6cm3xJlS15c=;
	b=TSJs/x2CArrORInwTAAX2+s77mvPHh7urmqrCXLsIkMu+YbIAFmM/yDuK0OYqHOuSnMR
	 S2j+O+re2kn0kDeOkPr5rmg0kZhmpNkgT/0Ue7GJJCVhpZ9OGlqar0Yh23AyYcm+XAdGP
	 Wwa1+YugxqRgRdZwmSexUh02gzEJ9n8GBWQ+gsUQRyqPRUDCPrZ7WTdfFDAuuUseEX1C7
	 IvcrafJ4pFExXC9HSXvGpc+kkSc33n0RjFkJISTyh2rLg/bH1q1v7IIRYEpakOUwYqEGk
	 +8VwOkANVITNeY6U8uAKaO3aOomXiKF15pk622OCXuumTOQahwUHT37cDguAK50xAPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=i5RNFrTt;
	arc=none smtp.remote-ip=202.12.124.137
Received: from flow-b2-smtp.messagingengine.com (flow-b2-smtp.messagingengine.com [202.12.124.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B536606A32A;
	Mon, 30 Nov 2026 11:05:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B536606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=i5RNFrTt
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.stl.internal (Postfix) with ESMTP id 845FB13032AE;
	Mon, 30 Nov 2026 06:05:41 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Mon, 30 Nov 2026 06:05:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796036740; x=
	1796040340; bh=bxpM2rfXqeU7j69cRr7rgHdoREAb+ECu6cm3xJlS15c=; b=i
	5RNFrTtIQTkkMAUHvLY3VxUVcRx/PTgSugytMn2l/Z+h8uz5CnbULSEAiajBkFc8
	kyB8hee3kY8W4y36v6KMLBa6TwqPt3ZxnJqDx20jNUDyLUT0yRM3fR75FmOg+OZY
	gdFovt+9h6GT94PddVSZ2OU/F02q+4Lrr1K9/ERVyb11Ecm2i/69ZVEtkQLiaWC4
	eWaX6v+uWrX7DJTsjOwoh4R0cUQDqo+fpyrXEJGqLWyuHMSo4cOMKNsS/bRKu+SD
	f34/pTxNXoIt0gSWXxSpuWczidGBhIoE1HSDMdzhXvf+TiNc3sM78/6nOo7NShCX
	lUbqO7azCh93pa5ncaqdw==
X-ME-Sender: <xms:glgNa8ueSMYEG44pr-8wwLrrA69vnwfVuISY2dKLyEPELS5_nXjrjg>
    <xme:glgNa0TSSPQl3A9i6JVJ0kDvhSvN48N65oc7znRY8oOn_t7EknvIrnBCcr60kO4e5
    rR1aBqsUYljc9R1hSGEVB-bOIzIHO-G51gkFjsXpLz7Gly0rsIMWqM>
X-ME-Proxy-Cause: dmFkZTFuASNmWSY8mQgIOdkPZ/lccAEE4HR/56nfUhCwxih8AGeyLw1QnOgcwQbo7RUUuj
    N0WAqxGwy1Jc4XFxXGZH5TS8QTt0MGBpYrHv62kbh98NCv8ddCo2ykri64BwPPDlyyXSVJ
    QXE51wF8xdoE1k8D+yYM5zsaHG2mpblb77Cx/jskgZg2F3ct+2+UMmhDM4Rg9es7dZmcV3
    S36kNh2d0VIURoyIGrR7oHcmBJdeN+/dfCcV3U0eBjZz10abk1kehNm7fNcgsjGNvnidT1
    MskYsviOovgJ/0fCVxS8Qw4fY8FuY4dYQ8kOCBjSi/jtawlF2ABrtAN64YUZg7xPTXU2D4
    lNQcyjooXp3Hq7X+smvm8bZvlKDYvLq0G+y+SYjvr3qPlaNpwe8XAd/c9oORZn5H1KYo3V
    hWGVfKqa6V3zw44AakZWrrpaUYEerIrpjuQDH81mQFP2dK+L/J7uLHcp4zB9IXMfX6K6IA
    MWxF2tHpteZ4m+LOilOkj/AsEE8cvMw1gEsVK8PXh1QNzIHOO9fVdJX21szecVrT7b5Qak
    fFPTEQFpfturYRHzJgL/0jziTXzvFwbCdwHHplVvRCOGbh+10meuCuH3eHqwhFyOJbFFbE
    wXIHRxSDUKmsEPLJzdOg4KccVyHWb+vrXMgXGDzkpJ6ZhV2ewVvsDt8wLAWg
X-ME-Proxy: <xmx:g1gNa6SY1jagvwuK2GWyyj4Es0IXUDsvJMluOTk3DkzyqGbt8IxYmw>
    <xmx:g1gNa-1QG6SdfrSzrCwYrtoIMC9fdzkAItidpV9MZb7J5sE9Mgo8FA>
    <xmx:g1gNa-AgXx77cf2AqF-olsXM_1JymzgSYicwOnp8qsiaAbz8BzI2SA>
    <xmx:g1gNayhdc2mpWFQWcLWMs1OSwiWjdeNWuapp3FS41kT5Z-jg3H3nqA>
    <xmx:hFgNa5kjOluOI2jjl7cGnHpyWSWH8TNQuB_a1nlHjbbTW4TLDuGQaT3c>
Feedback-ID: i59e84a84:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id F22F6F8009E; Mon, 30 Nov 2026 06:05:37 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: ArEMh7pwmuuN
Date: Mon, 30 Nov 2026 12:05:17 +0100
From: "Geert Uytterhoeven" <geert@linux-m68k.org>
To: sashiko-reviews@lists.linux.dev, "Geert Uytterhoeven" <geert@kernel.org>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
 "Rob Herring" <robh@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>,
 "Wolfram Sang" <wsa+renesas@sang-engineering.com>
Message-Id: <f672043a-0d54-4514-9723-dfd85ba51b3e@app.fastmail.com>
In-Reply-To: <sashiko-outbox-237909@kernel.org>
References: <cover.1795796064.git.geert+renesas@glider.be>
 <21bac4cbc704669700d62351ec8aefe1165b90ce.1795796064.git.geert+renesas@glider.be>
 <sashiko-outbox-237909@kernel.org>
Subject: Re: [PATCH v6 13/14] pmdomain: renesas: r8a78000: Add SCMI remapping support
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Sashiko,

On Fri, Nov 27, 2026, at 17:40, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] pmdomain: renesas: NULL deref in r8a78000_mdlc_put_rstcs() on
>   error
> - [Medium] pmdomain: renesas: device_node leak of scmi_clk_np in
>   r8a78000_mdlc_probe()
> --
>
> commit 8f10b43c90068feddde62d11d56b7f918de1b8e1
> Author: Geert Uytterhoeven <geert+renesas@glider.be>
>
> pmdomain: renesas: r8a78000: Add SCMI remapping support
>
> This commit extends the R-Car X5H Module Controller driver to remap
> hardware power domain, module clock, and reset IDs to SCMI firmware
> abstractions when SCMI is available.
>
>> diff --git a/drivers/pmdomain/renesas/r8a78000-mdlc.c b/drivers/pmdomain/renesas/r8a78000-mdlc.c
>> index 733bf68dab2ce..654c46f581478 100644
>> --- a/drivers/pmdomain/renesas/r8a78000-mdlc.c
>> +++ b/drivers/pmdomain/renesas/r8a78000-mdlc.c
> [ ... ]
>> @@ -178,8 +280,165 @@ static int r8a78000_mdlc_attach_dev(struct generic_pm_domain *domain,
> [ ... ]
>> +static void r8a78000_mdlc_put_rstcs(void *data)
>> +{
>> +	struct r8a78000_mdlc_priv *priv = data;
>> +
>> +	for (unsigned int i = priv->mod_map->size; i--; )
>> +		reset_control_put(priv->rstcs[i]);
>> +}
>> +
>> +static struct reset_control **r8a78000_mdlc_get_rstcs(
>> +					struct r8a78000_mdlc_priv *priv,
>> +					struct fwnode_handle *scmi_reset_fwnode)
>> +{

>> +	ret = devm_add_action_or_reset(dev, r8a78000_mdlc_put_rstcs, priv);
>> +	if (ret)
>> +		return dev_err_ptr_probe(dev, ret,
>> +					 "Failed to add reset put action\n");
>> +
>> +	return rstcs;
>>  }
>
> [Severity: Medium]
> Can r8a78000_mdlc_put_rstcs() dereference a NULL priv->rstcs pointer if
> devm_add_action_or_reset() fails?
>
> r8a78000_mdlc_probe() only assigns priv->rstcs after
> r8a78000_mdlc_get_rstcs() returns, so calling devm_add_action_or_reset()
> before priv->rstcs is set causes the failure path to index priv->rstcs[i]
> while priv->rstcs is still NULL and leak the reset controls in rstcs.

Yep. silly mistake, will fix in v7.

>> @@ -249,6 +517,47 @@ static int r8a78000_mdlc_probe(struct platform_device *pdev)

>> +	scmi_clk_np = scmi_find_proto(scmi, SCMI_PROTOCOL_CLOCK);
>> +	if (!scmi_clk_np) {
>> +		dev_dbg(dev, "Cannot find SCMI clock management protocol\n");
>> +		goto fallback;
>> +	}
>> +
>> +	scmi_reset_np = scmi_find_proto(scmi, SCMI_PROTOCOL_RESET);
>> +	if (!scmi_reset_np) {
>> +		dev_dbg(dev, "Cannot find SCMI reset management protocol\n");
>> +		goto fallback;
>> +	}
>> +
>> +	priv->scmi_clk_np = scmi_clk_np;
>> +	info = mdlc_data->fw_info;
>> +
>> +fallback:
> [ ... ]
>> @@ -295,11 +622,14 @@ static int r8a78000_mdlc_probe(struct platform_device *pdev)
>>  		return dev_err_probe(dev, ret,
>>  				     "Failed to register reset controller\n");
>>  
>> +	/* Retained in priv->scmi_clk_np */
>> +	retain_and_null_ptr(scmi_clk_np);
>> +
>>  	return 0;
>>  }
>
> [Severity: Medium]
> Does this leak the scmi_clk_np device_node reference when SCMI_PROTOCOL_RESET
> is missing?
>
> If scmi_find_proto(scmi, SCMI_PROTOCOL_CLOCK) succeeds but
> scmi_find_proto(scmi, SCMI_PROTOCOL_RESET) returns NULL, probe jumps to
> fallback without setting priv->scmi_clk_np, and the unconditional
> retain_and_null_ptr(scmi_clk_np) at the end of probe prevents the __free()
> cleanup from releasing scmi_clk_np. Using no_free_ptr(scmi_clk_np) when
> assigning priv->scmi_clk_np would avoid retaining it on the fallback path.

That won't help, as it won't be released on later failures.
It should only be retained when everything succeeds, and the pointer
was actually transferred to priv->scmi_clk_np.  Will fix in v7.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
