Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613659;
	b=16ST33A75PK+eXEOwgEhC6iHGrDp77YcuuSH1TPayOD6xA15MLJSyQsl2zq74as8TjSf
	 rd9l1/2jcXIqrfK5gG879dlNh8veGoELKqHIraqkcv1UfnmVf2bDFk4VX7eQi2jDs4C6H
	 /x5gn2s9Vth8KZhsedwJhO4mu07Odb4ucfsEFSGzEC2DgzirRkxBZLD+TAdsoc4uBaKbs
	 b2qWGTxhm9NTv4wvB5pHCSAma6/XD4qfAVvaV1Fd3k3yXlf37YsIvE6f7TnWF11hK4woD
	 rnwm9DdlcFqrwwf3LQuWckxHZc3UNtgUjILcjszbR17vthA0S4Q6CqyQJEr1rZIexSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=e0eFSlztLokx9i6RoUlXZ4fxpxyL1Du8kiVtIJueF+c=;
	b=boRhYTpJJbd2Kdoe9bfK65XC7RM/hx/2v16cjmE67cjCOk5idHB1Mqxbbo6DAd7IYvPV
	 QEUiTrekCkRMcWWTv+nq3aDj8s62O2dKIFw9Q2U7b6KV62ckgq+I7r3He9bpVTVEBKGtd
	 rEr7WJah1947sRMvUG57pwFCD9ZEJ5P1UPYv/+FI+HrqB9MDmathKMM+FbWJFx77pBcfp
	 0oHbfYqf21HlpV03aKTkvE832IQEtlHyLxDJejtpsLTPkDDEbqj48eNAKbn8QFOxXK1Xd
	 9sk0n73AxJ+FQQmFTDT6yFXeO0/hzPY8+V06CIYY5mRxpgQ7k1+VHwxaRBfJcMNO8cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=RYkNLLj7;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D6B1606A331
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 17:07:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D6B1606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=RYkNLLj7
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c56bf0629c1so148223666b.1
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 09:07:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797613657; x=1798218457; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e0eFSlztLokx9i6RoUlXZ4fxpxyL1Du8kiVtIJueF+c=;
        b=RYkNLLj7/ewL6yu0wI0LYrUDjUBNVr6C/KHIWb7vfUa3yqlQeae20gMKiGF/aCRyQ/
         U+yuW4LS5kmtcMnbDtMhCLq454edSlDmXQcFtK7kxxGjPWHa35lt1ojDZNJrXhkxLxmN
         ew6J8JSp4VBCzpFWL5Q28f6XFv9/4msJjReBKThyfU3Ulktbl7HVsoXiFnAfC0N8PJcz
         0kUHAHP/ZASePHTw3x8rJWzeK0bgqMgNIJCjrz04BQyIKKNvbu6nxb3Z9qEuSDDGnV3Y
         VMWhOddFEMR/XJpyNGYcPKC+VBhQ02UHLtteCc+hGKIeIcMTigW0AFMishirt0j5uCyY
         57lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613657; x=1798218457;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e0eFSlztLokx9i6RoUlXZ4fxpxyL1Du8kiVtIJueF+c=;
        b=h/9kNCcnv8nbCqe1239ak+HdwFae3qLUB+1WbslWYTs61UOY5QGGBexpXwgvDJHlTH
         fjQd/JLLjnR1i0leaLxdUb9dvOfegrypHqBMJgpvOdBa9SeiA07GRDoL8xZRTzKSrNvv
         R7Q/3JDS0iRCQNL45x1oJBtUM/tQPOX/UXvWqKhC6lQ88lQ/uUMlR7Nr273prRo9A2lO
         LloypneAi3IGM8m7K+RcmJgY1iFVBW7LPmGN0BEYzFJ5AEtaEFktjtGm+lDEBKWypGyA
         UPcGaphIOPoFKvaMaBNsBUvc7/C0hYynNNgB85sbIxvBJWwU1D+Rj/g6tHoqqGoXoBeP
         gEKA==
X-Forwarded-Encrypted: i=1; AL+hErH2zsUoIyYUCjxmlGlKEbxrdM5Q/JMIzYiTuEayDVviXAUNFXSH1z9YC1ZMw6rC5W/HRxvgH+axiw8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFi2qf379q40ez6fAh0ewzqotXVoVD1OCt+zZ0pWEuL3sE0OHTO
	BkDk+CZFaectE16o2d4I28vqAYd08KjJZOD32PAtDEidIct6u+OCcvpkc96otQFYYMo=
X-Gm-Gg: AZFdTZctFuijx1WZKp8U0ZItPPmtJtmWJ7Xpf7IzD1XTKgTi7hn/TfcXpcvBezYn0AS
	VrCa+GAeJrqIisprAiDfKV6g+LvHYLN/fpv5Zbkni33zqjL+T88FhDRAVB3tirepGgHeB9IneHQ
	42wVypTkOXHmP2ACpophaX/mNKYGoexGnB1bwiMsm+nmRE9l4vSFxGNoAOl2/U6XwO2J8NI9KK+
	9sxPNxBPgGi3nUSgKdAwGKOXsYDybW5JXJQNQNADSdRkVzZMTL093HZSKEEhJsPSSi6/RCBtK/h
	oyyhFnV1z7cxZUZPtFt++Tbfe9YWwlHWARruUfFC/t+55Gdx+XKbLqTryKwsn6azENa1eYhPQ/V
	XHKmc0vAPOeMnz6DisZJSaUDuH9Mj+bkextYjceou3rx3DWZor3wmEbvlROrP5ZtVY5IFoIobQd
	YV7FyieSpWrPcAK0ARddPtMlRa/PjiFP5cJUu9z1Xq8tOEfsNZVc6FiHpBhUNj2A6gFiGkRmcES
	SJzl3rlvImHDUQ8bWp2GUP7WwTWACj3TplRDgJxyt+59qTdrtWT2V4mWgdxq7C0Een35i1pLDdz
	r0dzJSomw5dMLNQ8/qQgLwmpBjwXBCbHaX53oeBgz0uc+PLXb85pwqZODa50Msm0zclgELtwrHz
	nFFXo33NOUqs3efaI7zRgNwbj979q9XQsb2An9A==
X-Received: by 2002:a17:907:b411:b0:c57:4fd0:69d4 with SMTP id a640c23a62f3a-c5991481757mr37633366b.18.1797613656661;
        Fri, 18 Dec 2026 09:07:36 -0800 (PST)
Received: from localhost (p200300f65f125a0810b4c1c0c6828348.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:10b4:c1c0:c682:8348])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm22683388f8f.4.2026.12.18.09.07.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:07:35 -0800 (PST)
Date: Fri, 18 Dec 2026 18:07:33 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Han Gao <gaohan@iscas.ac.cn>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>, 
	Chao Wei <chao.wei@sophgo.com>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Richard Cochran <richardcochran@gmail.com>, Chen Wang <unicorn_wang@outlook.com>, devicetree@vger.kernel.org, 
	sophgo@lists.linux.dev, linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org, Icenowy Zheng <uwu@icenowy.me>, 
	Yao Zi <me@ziyao.cc>, Han Gao <rabenda.cn@gmail.com>, netdev@vger.kernel.org
Subject: Re: [PATCH 03/12] clocksource/drivers/sg2042: Add the SG2042 shared
 timer driver
Message-ID: <ayVnvmKMc9WG-sTw@monoceros>
References: <20261216-sg2042-pisces-v1-0-f0466c2bda53@iscas.ac.cn>
 <20261216-sg2042-pisces-v1-3-f0466c2bda53@iscas.ac.cn>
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
	protocol="application/pgp-signature"; boundary="cfu7qlys4bwye75e"
Content-Disposition: inline
In-Reply-To: <20261216-sg2042-pisces-v1-3-f0466c2bda53@iscas.ac.cn>


--cfu7qlys4bwye75e
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 03/12] clocksource/drivers/sg2042: Add the SG2042 shared
 timer driver
MIME-Version: 1.0

Hello,

On Wed, Dec 16, 2026 at 08:45:36PM +0800, Han Gao wrote:
> +#include <linux/mod_devicetable.h>
> +#include <linux/platform_device.h>

<linux/platform_device.h> provides of_device_id.
<linux/mod_devicetable.h> provides many more *_device_id that you don't
need in this driver and thus introduces unneeded and unwanted build
dependencies. Please drop <linux/mod_devicetable.h>.

> [...]
> +static struct platform_driver sg2042_timer_driver = {
> +	.probe = sg2042_timer_probe,
> +	.driver = {
> +		.name = "sg2042-timer",
> +		.of_match_table = sg2042_timer_of_match,
> +		.suppress_bind_attrs = true,

Is it usual for timer drivers to have .suppress_bind_attrs = true? If
not, a comment why this is needed would be awesome.

> +	},
> +};
> +builtin_platform_driver(sg2042_timer_driver);

Best regards
Uwe

--cfu7qlys4bwye75e
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmslaFEACgkQj4D7WH0S
/k7XGgf/dNfLN8YnRSmzFlm3nooyNkIa8qrieG4SmX+jpjl0Ho/Wkmc/eo9sF9BL
rM2bsdmUgU33fT0B976RLXq5nolDf3TNuUKQ5mnuzrN/KrUWe2rR6bG7K8yATFzq
nYfwmUCqpgnbrIrTFwbby8EaeNH2EcgWF4z1OZ4aYLCGkfds5UayVCLSdqvVV+Vs
81l8+Ub6iqVpcAiNQYzrWp/2HBdVaxIEcyxPEv1Q7Jl9oWFAE+OCL05rTWn7j+fF
dFY7QIvXGMJAjJCh9qO+fPftE3rs99xlTJkdLyfvlmdtuBtjX6r8aFPjLk/xsi4n
aZgXueXN0oN6r5X7qx7ijiPk5/iEtg==
=bQit
-----END PGP SIGNATURE-----

--cfu7qlys4bwye75e--
