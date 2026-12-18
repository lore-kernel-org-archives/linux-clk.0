Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612450;
	b=YevKVnaEi4mCD48gOlt8lQ8b515ZscBjjTK9Jpk0VMFjw1Au8GmvhDjyw7M25MV88Gc/
	 uPs3KZuEATiOBD/gaDMv6Q+mF6eBVM4uSEpkiPpuOlXz2T0gJwt6sYGEW2Vsl4a4XA24p
	 +QBHLxxtJSbWaYSBJyFUBA6kAHaxtv6MRpqDaHGc++R9cqde09i8HaGhBZu5od/vC/9/2
	 ITkfVpey5A5+jhUje53fNeUYOosynC2PS6fzbvII7j09CebHe7mLVcZb11ZGi8ISJkT2Y
	 pGO/D6Y88DbjM/dxnXK/PBa7V5eECCcuYyHTpchIz90Y14DL/0Eo+SX5BpDaeLDcz6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612450;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=qu180HfuAbpD8XS71rOaT1Bl4hBs05+QExYd+fiCTWI=;
	b=hgPBPByUdSNWphHOpikRPZbbalyHkkCP9vChHmpqyYHvUZDatImfJFfHleho1MJP6mBg
	 JMjbZ5TKgMD7qaQ94WrOnWSKDqhYQM8uVI9byqql22M3oNE7mVD1IfK3X+ookB0vhlOf5
	 SSQwy66oNisd+NSQ/mkNV2+ject7SfIDA+15QwRcpoIFNKcc8n9afhT0iomABYrgI/bCt
	 BwkEOcVYPRZRumrI9iBU99ypUkpIoy0hOZ0OFfkI0RBI3F969Pd68mgwk8k48NdkEIJ9w
	 8EcJXaasdmairJe9g8VS1ffBEr2kTMtvbGt9J1rwZ7ifAzEkR/UMR1dtvtVvvwVi0oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=gQbEMclE;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=OMZFZroD;
	arc=none smtp.remote-ip=103.168.172.143
Received: from flow-a8-smtp.messagingengine.com (flow-a8-smtp.messagingengine.com [103.168.172.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A35BD606A333
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 16:47:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A35BD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=gQbEMclE;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=OMZFZroD
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id C47CE1380660
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 11:47:27 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Fri, 18 Dec 2026 11:47:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797612441;
	 x=1797616041; bh=qu180HfuAbpD8XS71rOaT1Bl4hBs05+QExYd+fiCTWI=; b=
	gQbEMclEyQ6aJUImE/AMiBXqwMAd5BDyTara1p1giFbZqGgl7b+T1rz+jUOroWEk
	bIRfje15xOdvLQ1FHW0BFMu6YzvCdhnegbsDP8r0ViKeyk0DDeqKchNnQ9RJBDhw
	9FzZ+wHG0V8Y9jmImFjLk6VJTCybbzqot74XiHOKrbFSPNukm5tS7EXKqx285mu9
	qLqKsBGSEpz25tcL6FqpQSkspF+UZ4kPglBicKfjuuhu9NYDy24YHIv20oCNUOyL
	c9Vv80sjSC1yhjAjZCfZE4z+ORL2aUq3ACZBuOhTqWzRtjpD2cRx7By+y1ijnvbQ
	K/N8Hvk49vJtTYi7IFwkmw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797612441; x=
	1797616041; bh=qu180HfuAbpD8XS71rOaT1Bl4hBs05+QExYd+fiCTWI=; b=O
	MZFZroDR5lIJMfJHsMGzeWHvlvqtQ7+pudWuaTQh+OwuIErywsnbSMd3Np+orrCc
	BlMuRC84oYLt8eoEbEwhUBn3MhinMQay5E0pIeEqraVvmiYctBJZetJJoDRbxqjW
	zwDK4TXWsFuMgdkPGj0tc3if0RobscMJMWC1fRJKOK8X7rVohMHLBOF4b+ur9ER2
	PkfQUScnVJpbjxAJZP8pJWYmbPJsuhyCfRbiH+AUTnTfsxdYvAuQO8wJxRd0YjR4
	UzsI4JY5uplgX7y7YNqbOpcmYZmYE00tUx8C3KlJ9usshxYGSFTnwiQ+iNK9GZJa
	D+1ZTxHVME9BkIFxScrEQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797612441; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LWNsa0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:dZ4kVbZg4rRA+5WzWkU7yTajWjQOxdfsxkN6HYgcFJfNN/J
	DZj3YHsOW7xEwLREh2ay4DjpyHMLl/H5noUpDVjUYVuYJoegR3q4PSMPowMRO1Np
	7Inf1w58EDt/DSzUK7nrXJQ/QUeBPJ7Pxm9nfFaN8RtckFx0pUOZVunw+viCkBrk
	lIXNOd3u2oP70w2WpLyWXUnUYvuQ4sntuYiwBkxMYjmjIpORzUmJ8n5ZSNbRu7rS
	hcw9FpcF82Sd3/6tYbC7dUe1LI+6r8SJEVB9VWLpj/37psF9mzjhJZ62BhgYEYNQ
	IQBwVpYU+rqk1g6mRwxtTNFsFvBXkcbFtmB8TFw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:3FaRW5V5hgu42mFEWA6JfqNTg/M5gowPxj50IOBYGeE=:Zjp5c3PRbLFrcUxgexvR9cqYoXnAsHeLc4IAg/D39+Q=;
X-ME-Sender: <xms:lGMla2An0LZFmcEPyJwpjMTGF6PPVw-bVOMYV-4OB7IH1S4hUQJgfg>
    <xme:lGMla7XXD0L_839ZMaR4SL4rGeQTRsnGDE-7_jaY5Xaz4dTWblqX_a2_7kenkiI0s
    Rgp--Nb_MtulowLwT5IFQbD_ZNA2oT9zdz3HHDdycYzBAqDsI2K6mE>
X-ME-Proxy-Cause: dmFkZTGKYeFd53u0vbKBMuaPIZxO9IBaZ+vZSBf/fd/i9MuREtBxoeOXatk1J7brN7xwUT
    uUfyZsVS7QPmvvWAxKtmcdOvdXxIFwCrtjRzV2477FN9pDp3RWc+RJTleQ+ycXnuaDghn5
    6FyL8NxcdNwSFKBdWj4veYCWP+/NrTSY2OTzR6HTWjTY2gtOt4wqMae8lDrSy4DvIVi9QZ
    0lOcnKuStLC/4RBet1ddlUXpksIF9m1UlGG4Cn87YFR80hdvyKvTElDZaq/P/02M+w0Kc0
    OnxIbvGqP9pLk9Wfbvk8J/J//rres9nQ4eQHwC0iQYodSIWAzs82pnb/FTRG47sMaD9xSe
    wNlpjkUf8IpAkcGTczi6bx4w71WKMuA6krvbMJorRMHe1FjmFnqtJcT6DXlHUnwsQlTlSK
    DfcwS5pNLH3To1afziQNd6WtgsduDrlB01McsBuALaV5px1I1AyQolGmhbdR4O0ubxJr7r
    6S3Fuhvh4TvzApLvgRdu4khIveNDBwKyIpMCk+T6mJUDAGI/c6ioPrwqROXyZtfEaw8voT
    bvI7mCYtxas+1kOWhR16CPcu8lOWdkqGA6AS2XN8rJYBFmqIiVv0Ocy2YuLLgm/TE46A0c
    s/hfXVyLmXucc+zgYGeYIlnPtm1QKA+64IaK2Lophudm20+IhgW2I4RR+PNA
X-ME-Proxy: <xmx:lmMlawm2FLFsTH4UkjEd-xWoLvp4dvmMZXGzRNoNKCb1xxc4mPCf8A>
    <xmx:lmMla4kz0jyA2C3qJ1ThJWS95vnauRL4XH5y6vsRzd4Gv_czidEeTw>
    <xmx:lmMla9UmuFrN2_iZaxLnCCKiiL9K5niHKxnZQ_hZORe_F4AT1IHEfw>
    <xmx:lmMla-99wvcYuIRoM_t4sQDv0Z_6VjROEDDwfhIZaanvjnlsEPey3Q>
    <xmx:mWMla7xZt1BPQE3x6F2YMGqj-eBc16PzEHgMRaeEyMdjwBy2lGSoOR3t>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 7F120F8009E; Fri, 18 Dec 2026 11:47:16 -0500 (EST)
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
X-ThreadId: A2OWhJIdbyU3
Date: Fri, 18 Dec 2026 17:46:55 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Ramesh Shanmugasundaram" <ramesh.shanmugasundaram.vt@renesas.com>
Cc: "Cosmin Tanislav" <cosmin-gabriel.tanislav.xa@renesas.com>,
 linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, "Biju Das" <biju.das.jz@bp.renesas.com>,
 "Daniel Lezcano" <daniel.lezcano@kernel.org>, tglx@kernel.org,
 "Rob Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Magnus Damm" <magnus.damm@gmail.com>,
 "Stephen Boyd" <sboyd@kernel.org>, "Brian Masney" <bmasney+clk@redhat.com>,
 "Jerome Brunet" <jbrunet+clk@baylibre.com>
Message-Id: <7c0f8d2d-1705-4e00-bc37-c351ba04a796@app.fastmail.com>
In-Reply-To: <20261216143034.135345-4-ramesh.shanmugasundaram.vt@renesas.com>
References: <20261216143034.135345-1-ramesh.shanmugasundaram.vt@renesas.com>
 <20261216143034.135345-4-ramesh.shanmugasundaram.vt@renesas.com>
Subject: Re: [PATCH 3/4] arm64: dts: renesas: r9a08g046: Add MTU3a node
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Dec 16, 2026, at 15:30, Ramesh Shanmugasundaram wrote:
> Add the MTU3a node to the RZ/G3L SoC DTSI.
>
> On RZ/G3L the ICU INTPMSEL{0,1} registers control the routes of
> all 43 MTU3a interrupts to the GIC, and 29 of these SPIs are
> shared with GPT. None of the MTU3a interrupts reach the GIC at
> reset. The PWM and counter drivers do not use interrupts, so the
> reset selection is kept.
>
> Signed-off-by: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
