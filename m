Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840273;
	b=g94TFAuPLUHEIaLZCzENQ5RCA/XYmq74nmWJVqOnmoILBv3baF3uvmSJjTAbhlQBWjud
	 R/RgweCMOBO4NL6EcsL7iINIfW2jSgkl1x0zSkdQ3SaU4Jvhuj34XaHF4m3eFPk7Eckl8
	 JpG+eUyktLUwXzY4BqWvMRY+DtP+J3sJg0GpLhex09FD0MW9dvVfN1Nzlr2gw1y8Tcl7O
	 KK1HAPF3b5i7hsXLMpl8GPFWvqwKhzdm1M79J0RY30xuVjkX2VSjWwSo35cwJlxZLq2BW
	 472THGZY7t3vtKKCZidQIQNgKv/zVzNNEqDNT3j/BLZuN1icOcPE6CT780MEcksA5Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=z3SonMsedInwLzEdXbwtoABQ/uq0Uwn5U7usLS77fRo=;
	b=bOwDbITK9/igBCPBH7SV2rGV9xhBrMCQkSuXgddNCqg5LhOLTfh9VmtP0y1feX8H73r9
	 1D5v8O2duKgkRuxX8CfJg5AZpixURWeVqY+I/qZksj5xFIDmaD1C2b5/P5cFEFsr1q4ja
	 8IxvOgYW/Kq+y8X198GktOafCgzRHr34/G+uLjMNtlWt6AOiMlIlgZbZwrdSq2isesvtY
	 qJb1DDQYUuvYVjWGdRB1nkmq/JTqTW9Q8WhDEuVsNGUMzL0OuXA9k6eWcA2c2UX4b+bNX
	 5TlL+aIMGdfIXpncPCmeq9QtfkgqHHa05XO8a+9V0ufQstz+e5yOi3Ons6Q/3lOsBnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZP+OqTyD;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8618606A31A
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 08:04:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8618606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZP+OqTyD
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4efa36da9ccso616152f8f.0
        for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 00:04:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797840271; x=1798445071; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=z3SonMsedInwLzEdXbwtoABQ/uq0Uwn5U7usLS77fRo=;
        b=ZP+OqTyDccrVPM1tpTr4wyeiOStw6IsThkLhLnUkv0vKmXo/CCW29T0MABOh/xmyFu
         ekVhkuXlvdrXvPEcUUwUE/VH5XoM8ugp3fxvu1PdLqbS2gbkE2um+NxKSeKx+faLDM1Z
         qaSXxsQKpEXdhQDWUG3POQBmAUrp/wCdDF7XBm318Ua8SaFSoYjamcF1oxULc2OdtGDw
         lnmQlJzy7avwLzKc1DWZ1j2dTd1NoG/MBiF9pMnyONP40+EPYvXQQsmRmr1RJtMAREdb
         ee4zvVZvRZP8pclCmTqPJRaviFwSyOFA8uJW0c6RU14e6W9I7Cdc2S8ahl380BMzOZB3
         UjNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797840271; x=1798445071;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z3SonMsedInwLzEdXbwtoABQ/uq0Uwn5U7usLS77fRo=;
        b=i/MIn4HcGkfLA+HgQaJkvpoTYlr16YhiOxeZNICt2cXAJ96DkQW3lsxxyFaaj5Tlnq
         rNiRyz4YjmjefjAanGI7rn64/db++SDRZsYZvUCjx2t+FqVyhbC0UDz6oOlvAPO6TMzD
         DzKqD2eR8SKtmhfo9sOi6MaPrbCglpn3732OD1B23JaU1TJTKuXrZfAivLV5J4Tb3jIZ
         TX7hQ3MuGvw/4hsZEzrINjB9tvvNJiTZh0QLrN1YvBvOc7mw+ZZ/SscKdi75qIFVtOkS
         br8y+pFd1ZXz7OLnPsyh6xLN+NLME/LOOViqTcvGeYCAhmcnw8bSjATL30jJ6Pt5EFiw
         8+3A==
X-Forwarded-Encrypted: i=1; AL+hErH47UlWrVm8NfBXh8Sr2WX+dGJZlgSoDQ1EO6xNUaxpuzEEOw5dZvKFW+wVoX00ocknTEzmTN9p/sI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFi5wQpsj5XJdKrPZokM58EiWZDo6eJ0cvBNRk7Z5CklZc3fTtI
	LuzrsgmxaqdMOb1NHiVMfSsPbTrbn/QA/Ui/eK1gq8gRr9WhIclGCE2962zLXtqoEQg=
X-Gm-Gg: AZFdTZcoVEARlEC1Dy0ykDJaRxlbXsElLZAdpVzZMK9RwE/N++YEQRS0bzOrWbT9uB6
	zzpfpnyuZHQYG6xJInevu+b57OvchyYavvVoO5YUkapQWbc6mmRK9+0LIHZ/z+VPAwEQGTrIYA0
	PiulHalRKreRgyqRptcocZe7M+KbzuLrsttqARtZmJwxsMCWyKrtydZp1XHEJLbUa9F2pWTGl4Z
	90xno0zhsjy0HgDZPQcRH1qSCZlrdct4qoSBSyjhdH0SRy1F/UvLMoFoy23Oln7Vw93zTmJWOXQ
	RZwWCJZaIMK+lnmGu0SPcTIDSpLJJx/GRXX8O8R+KkJ5X3Fb0B27u6dWJ+sSIvqUbEQMyueZfvf
	7lVkLivURwwrTcz6l1MQhamRa8/3GfAMQzl2UnJ/I7O3Ne34Vz1Uib4M0Pc4rw4Bj7lMtensM3K
	+VBdoxs39KNyzcB0zrQeZ3gRm+5gxb9rpkIMBSe00ihAZ16LvXJRr2pFMr9HeJXbMR8qMUzG9rl
	VgUtW3i35i4V9Ewo9dzlZ+8xWtNoOEMw5FtOBe4uHCwXDklDFrjWFz7orYjJJ4jqg9miIf9u2Rj
	ZYgThBv+cwgj5NDvz3QKwKY+jf04oCWnqvzsq3roDp/xv5NjjZO/Sjr4nvCYDjYRk8TkTWaxRqK
	twwE5IoBD/HL7dgx4Xs7o17sN3B4qMmP6bXEHFg==
X-Received: by 2002:a05:600c:4ecc:b0:4bc:36a1:e30e with SMTP id 5b1f17b1804b1-4bdb28b8133mr109556835e9.31.1797840270825;
        Mon, 21 Dec 2026 00:04:30 -0800 (PST)
Received: from localhost (p200300f65f125a08249dda7ed5574628.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:249d:da7e:d557:4628])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad9a82sm159001695e9.3.2026.12.21.00.04.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:04:28 -0800 (PST)
Date: Mon, 21 Dec 2026 09:04:26 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
	Konrad Dybcio <konradybcio@kernel.org>, Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
	Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>, 
	Jessica Zhang <jesszhan0024@gmail.com>, Marijn Suijten <marijn.suijten@somainline.org>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Jordan Crouse <jordan@cosmicpenguin.net>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Oleksij Rempel <o.rempel@pengutronix.de>, 
	Jon Hunter <jonathanh@nvidia.com>, Romain Gantois <romain.gantois@bootlin.com>, 
	Robert Marko <robimarko@gmail.com>, Bjorn Andersson <andersson@kernel.org>, 
	Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, 
	Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>, 
	Yassine Oudjana <y.oudjana@protonmail.com>, linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	freedreno@lists.freedesktop.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-pm@vger.kernel.org, mfd@lists.linux.dev, linux-clk@vger.kernel.org, 
	Krzysztof Kozlowski <krzk@kernel.org>
Subject: Re: [PATCH v16 41/70] pmdomain: qcom: add the SDM630 GFX CPR4 driver
Message-ID: <ayjc6_HlCSsanj_v@monoceros>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-41-34de6f321794@oss.qualcomm.com>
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
	protocol="application/pgp-signature"; boundary="u55gmjnuyawbpbtd"
Content-Disposition: inline
In-Reply-To: <20261219-cpr3-gfx-v16-41-34de6f321794@oss.qualcomm.com>


--u55gmjnuyawbpbtd
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v16 41/70] pmdomain: qcom: add the SDM630 GFX CPR4 driver
MIME-Version: 1.0

On Sat, Dec 19, 2026 at 01:12:07AM +0200, Dmitry Baryshkov wrote:
> +#include <linux/mod_devicetable.h>
> +[...]
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h>.
<linux/platform_device.h> already gives you of_device_id, so
<linux/mod_devicetable.h> can just be dropped.

(Background is that <linux/mod_devicetable.h> is a dependency hog
pulling in stuff from several subsystems and thus making your driver
dependant on all of these. I'm working on removing that header for this
reason, so it's great if no new users pop up.)

Best regards
Uwe

--u55gmjnuyawbpbtd
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmso3YcACgkQj4D7WH0S
/k70JwgApyHg3tqEyrmJtYi/TsVYE/BgAJLdXvSHkbXf1BWTul7nz7L7YHtnfccT
+mkMVRNQDauX/zR+Jjo4EessxwMOo1205VxodM8EUunQEFNufato7ArsNi9svm8k
CjCsla4tGswXrB2KpeVP+lQVn1TEelB9WCZ+mQVQ5Ga4BIyd6UZnpQoYmYpf8wdE
Fw8a1CQR75Om6tWoDVb4e3dpyRkJcQmVccRXZLVaPvvxQFbUVX09LW7FZ4x847++
Zuw6zlzfpkNQsZpUUKvY4uZk6mwY8RsP75ZrFJRsQclgmhiKBwnpKwDbJaM+7Ber
1tAHM3Ck0CvOhtrxWF2gDawHdeQOnQ==
=V+Ar
-----END PGP SIGNATURE-----

--u55gmjnuyawbpbtd--
