Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985956;
	b=LfKeON03B/pe1jJAAD14AblwFqKW1JYgsds03PJSPErb5lHK9+q4GnhGRpzXclAXn1E8
	 Rm6pivFpzh229VFdRziG0F7Ymi+rY6hnXvI2g4U3SLSk7y93r7UxJTSr+EGCah5ou/Ip0
	 tJeiWqbi6nTODp47RG4QFvstQFMi/GDv+Ro1zxyhYPdnGQFpynxXBimLsZfRoPQNxIkDN
	 kDeX9O9IHGYxRB/hYoQzx+6n7iTuuKMBHQj7xcbU56aEfQOq96ND0bKiXtZvJaJ3DcORX
	 D7WhuKlTrd4RaCBFetwq+R/+YJLfSrXIzQ2Oq7keEdPjOw5NVGiz1OL1cKuNZRoBi4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985956;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Last-TLS-Session-Version;
	bh=PMRj9R8qAk7GItDIvvJNEPjX44VNe4gN4CcAPwuSRNM=;
	b=g/nO7F1f9TaMxPZPIXdt5rLNyiI7i7tIY7JN5H4S0nS+TCgTvSED2nPkvca4Q0Tdtqgq
	 0wdr/q4VZjvrNwicQNQryUJfKBfLK97w4h9F4UIQNJ/SIHdysvKDjpMD7FvoM7GW7I5EB
	 4sFh1W8E777Jy8vLK4K98q8SKVu0scuQMxf9PNv+GvVOXbSaDh+6eeUlJsLz4/SCtr2yL
	 dD7D4vKQQqRifcYGq864OfmoUHRz19TUeV1Rq0QZN56MiHwolhvU+vekM0qfR3BB/6tSR
	 C+VirbK8nyCMylDdphsWyClz+jwpxf+YGYwBI2JL9Fqc6ljBlarEzSGnI5A5QLEECJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="KwjTDp/G";
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BF63606A31A;
	Fri, 11 Dec 2026 10:45:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BF63606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=KwjTDp/G
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 0B65D1A1A4B;
	Fri, 11 Dec 2026 10:45:55 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id CE4FF60223;
	Fri, 11 Dec 2026 10:45:54 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 43F9711ED04E6;
	Fri, 11 Dec 2026 11:45:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796985953; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=PMRj9R8qAk7GItDIvvJNEPjX44VNe4gN4CcAPwuSRNM=;
	b=KwjTDp/GaoCcjAk0OpscsVd1JvAoMV3yvDuCaIfzh/Kz6+F6AbDDv2O86jSL2d7q7IIlEz
	dTrJp0dSI4q4WqjBch2TA9C4lcfVvgFmla3EbCcdgOTe2AuF5j6kWjuToKpMyI3UNq4bH5
	t7T67LQgtvSpgSBsjoyqVA79l9BVHPB8DpChODYnv4W4vXjHNDA7MHJM61/biyqDGzG1Qm
	igeZaMWswl0Imn/zA2fdIKAzqH+JjrP8nVYMGvZ9iaY/61kzR4EbrJ2L1ytZqEl+ZB0VDa
	XpXf5b3L+JvuLGmybv4cSbe+KUaGTH8PDLsyu4GC2QPu6U/4y8sxpe2Aa/U94A==
From: =?UTF-8?B?QmVub8OudA==?= Monin <benoit.monin@bootlin.com>
To: Uwe =?UTF-8?B?S2xlaW5lLUvDtm5pZw==?= <u.kleine-koenig@baylibre.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Jun Chang <jun.chang@metanoia-comm.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Randolph Sheng-Kai =?UTF-8?B?TGluKOael+iBluWHsSk=?= <randolph@andestech.com>,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/4] clk: metanoia: add MT2824 PLL driver
Date: Fri, 11 Dec 2026 11:45:50 +0100
Message-ID: <EeG90nsZR1Kvuq4NIR4epQ@bootlin.com>
In-Reply-To: <axrnIUZ-_x0VtfMG@monoceros>
References:
 <20261210-mt2824-clk-v1-0-3b9858947189@bootlin.com>
 <20261210-mt2824-clk-v1-3-3b9858947189@bootlin.com>
 <axrnIUZ-_x0VtfMG@monoceros>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-Last-TLS-Session-Version: TLSv1.3

On Thursday, 10 December 2026 at 18:54:51 CET, Uwe Kleine-K=C3=B6nig wrote:
> On Thu, Dec 10, 2026 at 11:57:34AM +0100, Beno=C3=AEt Monin wrote:
> > +#include <linux/mod_devicetable.h>
> > +#include <linux/platform_device.h>
>=20
> <linux/platform_device.h> already provides struct of_device_id with less
> overhead than <linux/mod_devicetable.h>. So please drop
> <linux/mod_devicetable.h>.
>=20
> Similar for patch 4/4.
>=20
Thanks, will do.

> Best regards
> Uwe
>=20


Best regards,
=2D-=20
Beno=C3=AEt


