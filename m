Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925295;
	b=kn2T2RvQ3EnuYNyJFrkt7PN40ZOUdiVWOyFuWAhvzYVxF9VAp+x43NxFHrxZuMFcCosX
	 EdNhmsC6XgjbgoJ8MUtVM82l4Bx9dotJJwz+pElutEaZhPgwbPUiDdtRK5e0M3CGOVVyG
	 N0UrWkpLFHm4Je+z/hFp6hPid0Fh+dOQN85CAYk6ZUWwdXqN0FrPGEyFDns+lisPhCguN
	 BPpECjNwJhXaZCezWbanIibr5nQSnA8q25WzZNJMiWIatKy75fI+iMZHel5Aljk/NoTb/
	 Eev6DpQSlYe+Uj2cFtyFL+cDYNEy7/VKZ961vGFQghgmIFKwuvoGxXeBUC2BURIPn8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=6AgGrJSjVzZ5RSxx3acVOKrZDDESDE93n3XPsLlglxk=;
	b=niq4HHl5r18S1/QPIvYgLzJJvbbafUpo3ove9eUAdn21T8reiczAiFDko3yXA6xZJ0/S
	 qD1pEJNbcgN0jNpnzZ8H1ECQLnchbkg9h2gOV9KCgOp/6qeSK7WUgHkckVTl6PNrYsbbI
	 FPVuWJu79+KQ4VC1O7fAZdPImnobSSmdrH4Z5TpeBidFuTcJIWH/0vWEQlDperHTojhOV
	 zqTw+ZRxqz5RxnVQXW5QbEN2bAFKi7hBO2EUnzNbJ9xrlmJWJJoU34po5TOE9coeqeBlw
	 U48gys25hITdl8nf82cKKdMwLCdCWCO7VmklXxgYgavOIWVCJFccO7vieo0J/wIUulg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=oagt2GWm;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B41F0606A31D
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 17:54:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B41F0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=oagt2GWm
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so25734f8f.1
        for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 09:54:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796925293; x=1797530093; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6AgGrJSjVzZ5RSxx3acVOKrZDDESDE93n3XPsLlglxk=;
        b=oagt2GWm+UpZ5sg7KBkxSP6W49GBCNEm5COHKS0i8rqrfy5y5aRUasWSl8JKHJLHQW
         p0xP2q9uwb4kG/+GPNX2NQ5Msvtb2uVYaxh87+/jHpIQL2yskpxCWTJ9vyZTxibjMW+j
         7COppYQ0fimtFdPxNYZ1cOYGLApGoY7osS9xbCZVIZgGmNVm8xCNunIgZIO+qYZWubFU
         SYamcCHbmWDcpS/Uht4I2W7jqvYAPRk95mDEvd5XF6OaowyvK9OYV7ku5MkZ6Ln+7Kpq
         UkT/NKmsBz2Z2sIDQUvdmvvejtIcQwMsi2/nDz3dwo5vlxXRmaH8fNn5TTwcHh77G7uS
         yPyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925293; x=1797530093;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6AgGrJSjVzZ5RSxx3acVOKrZDDESDE93n3XPsLlglxk=;
        b=QbnZRDDmn22RY+Bvwn5JkIppbHuvyfuov4G8zTA1BSxyVLu3J1qaD71NHh8SxcP0pV
         jfNx0JH/M/scSYF90rlOGVtZalgPvEXaTOZbMTO+5DcNpUyiSGFLd8C8TOkZIQTDB4bI
         K5nrVkAqlKxYu/vv7hZhGTp6IFslRDSZOqWdTWLrJGdW+rzLSTUfnTbzL66A06CzN1TZ
         qvIDSr12Rxx0b7xFPIlV9OgsKE7V6TpQIyrYsi5ity41qTEgC520VLzMh2D+7q/5XqkW
         oRS3LiFUykCoK/xWFQHySTUUtkClwARu/CMlLqXtZtv+8A35XHtHNW/BOlQAdV0WA5UO
         Gyrg==
X-Forwarded-Encrypted: i=1; AL+hErHQlI8DKntdSpa98GUeR2sViueStVVkHG4mJVAoPPi1ZNky1jSH6CAJeTjPmAWnkWuGu6PPWMejIfo=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2abnNPjFDGEr+5+bF8X5mp2fQRRmy7s1Ttgcw4OBWeA3BChCh
	le0PTIwMgG2mERbFCqLYq4N80XljZDy8i6xvIURnrw4phHFK6dxsCTQxofc6Fu6uBaM=
X-Gm-Gg: AZFdTZcCuImJ3y0TgDFvwkWuDJa7IgI0nEhKgnxB9GweP/GVTTRji77MOKDDgGjpsvO
	Ga42+W+Ddh7lYM5b+q0I295uiMyx4YEXZsOREJNW5loxB1VkIbWaE3WszC+QOIdKArnWrSeSOhV
	6pIqpVTZm5BnGyfPRpjuW3lSowJHRBY/pcvgU4L4ERQ3tKrtX7YMyPBASTs6ur3e/ObzWIi4pfs
	x+Ckq9+hvk1tRQMw/JkEiOojv6/2c3+z0V3+O/08cpCp9Hi/488UWa4kUMEV85bODWLeWdFovm4
	Fef6Wxb4+2EErDznfM5NYmX9GzZEAwoQMGssMKjo8hdon8LP3AwnadbSN4OIWGl1xpRY3kPWloe
	7newu9tkiuPBO5gpw3xQbPQoepMb+1mjrG43xB80kZxQdMfVXDi5ZVY1m7YJlxe6+KPMlbgb4ta
	y8pZSjMUr4LSpaBYoWXVkpSxSgPuVsvIxEMct4aYHtFprRcznAHxJHdHkaUUYk7LjR3eB1k+pwd
	50c4q+HXfRvshzb6Rb5QNHBpYlr55r3VocxAdq+DVVVj23F7ybfDr+mvcrs0DbiENr6ywyr8r3X
	pkuYM30shFBDA7n/lLhWXtrlvkdajswuQoeXBxY0vvSGl7UN6kG6luaJomvrccRxojjvT1tq9Yj
	JecBhyUjyb8fCoyvGjewSQ2xOEsQu/Y1UdDfTKA==
X-Received: by 2002:a05:6000:144c:b0:4ab:7c3:101 with SMTP id ffacd0b85a97d-4e0496ec265mr10899286f8f.22.1796925293053;
        Thu, 10 Dec 2026 09:54:53 -0800 (PST)
Received: from localhost (p200300f65f125a08aaf95971aa3b7ddb.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:aaf9:5971:aa3b:7ddb])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e027be5af2sm11725784f8f.18.2026.12.10.09.54.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:54:52 -0800 (PST)
Date: Thu, 10 Dec 2026 18:54:51 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: =?utf-8?Q?Beno=C3=AEt?= Monin <benoit.monin@bootlin.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jun Chang <jun.chang@metanoia-comm.com>, Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
	Randolph Sheng-Kai =?utf-8?B?TGluKOael+iBluWHsSk=?= <randolph@andestech.com>, linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/4] clk: metanoia: add MT2824 PLL driver
Message-ID: <axrnIUZ-_x0VtfMG@monoceros>
References: <20261210-mt2824-clk-v1-0-3b9858947189@bootlin.com>
 <20261210-mt2824-clk-v1-3-3b9858947189@bootlin.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="tvo34poxgfxcuzb5"
Content-Disposition: inline
In-Reply-To: <20261210-mt2824-clk-v1-3-3b9858947189@bootlin.com>


--tvo34poxgfxcuzb5
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 3/4] clk: metanoia: add MT2824 PLL driver
MIME-Version: 1.0

On Thu, Dec 10, 2026 at 11:57:34AM +0100, Beno=EEt Monin wrote:
> +#include <linux/mod_devicetable.h>
> +#include <linux/platform_device.h>

<linux/platform_device.h> already provides struct of_device_id with less
overhead than <linux/mod_devicetable.h>. So please drop
<linux/mod_devicetable.h>.

Similar for patch 4/4.

Best regards
Uwe

--tvo34poxgfxcuzb5
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsa52kACgkQj4D7WH0S
/k5cNgf/XWMTnK5VHnqYW3R3nzdxZhwSL3SnLi9ayb5WDp6jnF9T4t1Cui6t8xYA
+0zxHe9KEHU7fWnvzbOrfywRgFHnDF9o8XoJsJ3bUvinURMzyWLEP9ZbHOdtumsD
MYS/rE0WN2JG8D9b/xHRUFMnRQLo7E4eyKgzu4inLTJ0Ayi1/UOs29jzLVB7VEuJ
QTl3uUtgq4M8IQQBkPN9qr6K2Fk9E473xL3c7CWo7RlA3Nd07rHHg0gPwj37yS45
+/qe1gl6Cy/jBxiY2MUKVOKoPGMrn1jtv8KpVAO9CtJNpUdWYFnjKrqKOx96Scm+
NKzrCik8IgXoMe85Kv1JR/g87W+e7w==
=qm0B
-----END PGP SIGNATURE-----

--tvo34poxgfxcuzb5--
