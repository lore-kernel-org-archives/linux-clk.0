Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985807;
	b=VcJCyi26hA1qIr0LbvV93Nzr1kT+3RaiEjYFrYZT1s1gghgYj51Kd4a74JPFn9t6lhcm
	 eaWOs2Jc7kkmI7c4CWnEi1UtvTbrWNhX9XXEzz1n9XWJBuLAPQkDhdtsgAIHfrpT8re72
	 H+h8XrSTEnC42he+qNaBXjlfxXmSvu1CKFo0xydP3una1taOr+xFr1hoeJKXjt5Y68Afz
	 2F9flYm/DcHGxWagWUD49aMmhOHCmsDEWAFadz7adQ6g/FueQueCMO8f+uwEDf9JEmmW3
	 P4vnaXH7uPItksUFZaAjOkpH7qw0b5ZJYd6r2YnfI+qGosDXoUSPvPmIxJNFqazOTow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985807;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=/0tWPekjzjlVtj09F9bJZAbPJtV+2w9KzXZHrtrKgRU=;
	b=Q+4sfH2Vk6gsLwBGc2RtLIY/QJmH+nsNma24H0ezeeaelZh5stshKNGy26uBGisrz7os
	 ShGYUVvFK1wVP3OC+WNYnU3WcH+DvSXrz1La91AnX6WwJ1gic+JvcgKR05Lz/HtDkD+A6
	 1oq5L8JlYb0rIE0RZPhgM1/8Dkbe9QhpPnKP32PBt0sBhC7xpK8/qA3SgmvTPIJLI7tzl
	 2Zs70un8aTFdI8WKqZuYiW+qLzeK8D7T6cCBH8grgwItip5jjtJcv//Dd+SC8zWTyomzn
	 F043JojTTwefMro2buS4695CYtFbABaps7VbcTx+RGeJomV3fMpNHoLRb3Ggg/uxvpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=h71JtFjh;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=2N9+B8kZ;
	arc=none smtp.remote-ip=103.168.172.137
Received: from flow-a2-smtp.messagingengine.com (flow-a2-smtp.messagingengine.com [103.168.172.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BADD1606A31A
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 10:43:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BADD1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=h71JtFjh;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=2N9+B8kZ
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id EA33913803C9
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 05:43:25 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Fri, 11 Dec 2026 05:43:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796985803;
	 x=1796989403; bh=/0tWPekjzjlVtj09F9bJZAbPJtV+2w9KzXZHrtrKgRU=; b=
	h71JtFjhjWHWX4N/lpmLuxxnPugGiyJNrWUTgKaJf1uFwadDpKIDOOEFnbwyT3U6
	mlyQR7LuZKDjoqRzXNJrRPuGDwbyIRm0ckpQ7Ng362rSVTsXqQVDdftkMK48jIx5
	fMkBebpR2nZKnleUPmdW2cyRFewJmsagzNZ0GUm+aWGCISbFZ5mJbhiVbs3FoIC8
	1S2D7ACPBaQhVHmx4PR9ZJQa0CQyKOKdvzf3Ko8z2c6dQmqI8wQQf9CAE3/QqVW/
	iMjrQw1zmbkFjFKuffp6xvzV2/u88ckKidIm9Aq5TKHcdo7745EPKG2MlZeVOGJ4
	93E2MD2IZo9CmSVG90dUTg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796985803; x=
	1796989403; bh=/0tWPekjzjlVtj09F9bJZAbPJtV+2w9KzXZHrtrKgRU=; b=2
	N9+B8kZ0b6V4uplIzETKv8ie0FuRtuDDfhydRWwe75HVsS2CWSoSB+WnMZaUcwyf
	BmQRv8x16te/aDJBD6N1yqK379y9u/TgdtvoBwsj9R4zCCqdg+HxITOD6QbIDCjN
	OdMX1wSYaQvf9axrFIbBw1dJygEfkK4hPM9qzVi9og/l3C1TNPYGMGKz0yE8qAaw
	jCqPn63tZyWEcDuvyCil3o9KlrAyrGQ/V/Iyg3ejt7MWvUsjPAX9l7/skFZEdtvk
	gC7d66+zQQIz4sVdmOzL4ODfiPYnDHe3azyrVhbA6as3rLcONILdDUE2xZ8N9L/A
	jV4vODPnHh6DtuzrWyJzQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796985803; d=fastmail.com;
	mf=PGdlZXJ0dUBmYXN0bWFpbC5jb20+;
	rt=PGxpbnV4LWNsa0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Ldo1YqD4gkXLBLfkccm9a2eNkzFtMPf4mGjMGgNl/0ii81y
	1vB93cuarYT6C/ob6eZxZ8Dy51TiHeUE9CUClUqwLbYgHf+7TXzNEt0DTaORvowk
	WfMFJvVTg8Od1cnrQkbi+1OdbZkCFeOBZCHHHgtGqEjM4H/0ARaXbclrDrG4mvTP
	kA9M8yjym8cKtib1DCA+2MRKedKaliqTUnWvLxSP0uwNi6PDpkOXL7E0QYk/NaXY
	DYI0uXRqk7NsMq7Viu/x+ufxdNPd22CA1EGG0MRdtWQtspIeHXwyRsel03YPDYDS
	4Gv/6+v2jwNSnEjFLs+qvzP38daTKUQOyuW8kDA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:12ZGRr590ohrrgiW0KcrL5dbvk1P975PlXTL4sjP0vQ=:pK61iVwhan5GJ18z3tZ1hsHI1KscfE9KA+FLf31JWfo=;
X-ME-Sender: <xms:yNMba2vudbS2SsQZSldLsHvW2kPZOTKTpCJktr0LokPKb9np5TF6zw>
    <xme:yNMba2R5nToSXljdeAvN_KsXjH6-aLy6KZLsUM0mymXmyAQSKy9DqsPpdjTBOC_Gn
    lwXahfGI6Q6GWmBSWNDFLM09Axgjjik4egm2yhi5hjTk0xJzgx1ytiD>
X-ME-Proxy-Cause: dmFkZTGSpfuJEePYVmVPzKejszAn7Gmbg3CF0QX5pAJycG59cy3qd7S4cScXMdOhwp5QLL
    arRtr0epB0/4ArzJz+4CRuZPfpnJp0ANueEK/58rWe24if7z60Jf1WB0hMLKVlzWm4EPlL
    Nx+UTm3KJ9dDdcPDD+cbF3kj/P1JXYbe7q7H49vNGItsoIB4WkiE917ZJJ2rWtBGKpsXNY
    +wmixbLU31WZ05Qa6GEbd8VHDwBlxOL+0ZOP3RYtHiTOSS9FIzp8frXf7C1iSE0a3LwGXp
    XZttud8v6G+OvTPKztfBOVBjPMnK8w6wxw1AIjUAUKAV4C/k3qOQM/Ky4vWn0UwxYcsjZU
    /9l2cbgEnW+0YG73roCNfMh8lKZa4JHHnFQaa2DzSQacaDv2jwDudE31NEnZ92DOTXVw1r
    gdkenGXvdOiW5hFiEipkXUINvmv9ApmOn7gC2p3kK/2uLdeveD5Oz3km/p3tZ7sUr8gHcQ
    j7J2guXyPpwNM+inncbkwii35QAjOHCqr4IX/cViLz8QoB4mvKdxv/hFAVPz3yLe1ohnMW
    yvi5IVwVVYQRhlMnJtNpL5VCadBogBtYS3Mo459Xm6oOOjKQ29Y16GdXr74y9B/jlkbRCg
    Q0+UMmSvE8L91rzmLoCOJpT5jqacrM7c8zLSpxfAYESOEsfYa57puPMDEz9g
X-ME-Proxy: <xmx:ytMba81XzgQNbDTp0PzIFregVz3hB-eq6qDOPkVkBWSN3N446arlGA>
    <xmx:ytMbayjeT3So2ZX8Gw1FxMI7lfHzf69cbVUn8UivRTawOlM3pRDJUw>
    <xmx:ytMba4aaZExvf87GZ_78LMHSHR5pefaaY_O-1sMZEH2tKAzmqGQUSg>
    <xmx:ytMba6QVX6wgiwkSJ0vKemqbGOS6D5STTOqSU6pWsyTeTZ-wH7KLVA>
    <xmx:y9Mba6QwwhxEe-VYbSSF5cDaubwvINH__5UjqqLC2l3C3eoupsAyXwMj>
Feedback-ID: ie0a04a87:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id A6A73F8009E; Fri, 11 Dec 2026 05:43:20 -0500 (EST)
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
X-ThreadId: AbnzZLL-BB8w
Date: Fri, 11 Dec 2026 11:43:00 +0100
From: "Geert Uytterhoeven" <geertu@fastmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org,
 "Wolfram Sang" <wsa+renesas@sang-engineering.com>,
 "Ulf Hansson" <ulfh@kernel.org>
Message-Id: <89bfd3da-7d35-4884-913a-aba91b0c4013@app.fastmail.com>
In-Reply-To: <sashiko-outbox-263100@kernel.org>
References: <20261211100733.562390-1-geert@kernel.org>
 <sashiko-outbox-263100@kernel.org>
Subject: Re: [PATCH treewide] pmdomain: Pass genpdspec to .attach_dev() callback
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, Dec 11, 2026, at 11:33, sashiko-bot@kernel.org wrote:
>> --- a/drivers/pmdomain/xilinx/zynqmp-pm-domains.c
>> +++ b/drivers/pmdomain/xilinx/zynqmp-pm-domains.c
>> @@ -150,7 +150,8 @@ static int zynqmp_gpd_power_off(struct generic_pm_domain *domain)
>>   * Return: 0 on success, error code otherwise
>>   */
>>  static int zynqmp_gpd_attach_dev(struct generic_pm_domain *domain,
>> -				 struct device *dev)
>> +				 struct device *dev,
>> +				 const struct of_phandle_args *genpdspec)
>>  {
>>  	struct zynqmp_pm_domain *pd = to_zynqmp_pm_domain(domain);
>>  	int ret;
>
> [Severity: Low]
> Should the kernel-doc comment above zynqmp_gpd_attach_dev() be updated to
> describe @genpdspec?  Without it, W=1 and documentation builds will emit a
> scripts/kernel-doc warning for the undocumented parameter.

Thanks! (there just had to be one kerneldoc-enhanced callback ;-)

--- a/drivers/pmdomain/xilinx/zynqmp-pm-domains.c
+++ b/drivers/pmdomain/xilinx/zynqmp-pm-domains.c
@@ -146,6 +146,7 @@ static int zynqmp_gpd_power_off(struct generic_pm_domain *domain)
  * zynqmp_gpd_attach_dev() - Attach device to the PM domain
  * @domain:    Generic PM domain
  * @dev:       Device to attach
+ * @genpdspec: Power domain specifier used of looking up the PM domain
  *
  * Return: 0 on success, error code otherwise
  */

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
