Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413563;
	b=qvZFasqS2sqqHaA7c1cAj3OZ470aoXYog2ziJnuhB8xCF6G/MEKy5oN+J8J8b3jqbOhg
	 r0bc5jUisXXWQHlgryjQwWja4ihq7HYCMEQM5+otTAfL7tcVOKToqIrfAwCTjkpKLZ4zS
	 ejTZ6ywHBqt3M0Xm30vzvpJ103uiz+fJGJt5QEXI6OdESNJTM9TzqloUxHjYVn0MNBGUH
	 2ncxCSj2NKFk5MNRij0qlYZCKg1fVmhJnkjkpsZndc18DbXrmftwUwGmT/O6bQQ+bGMAQ
	 j0vAMjb5Bj3oJ15f/lQFhwnY6JLs+bOsHGM7JBez7c/WgZXXCQmD+yFr2RZSPOxJqxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=+ShuwF9JVsR7l+jUyAEu+1G9xjSEZuPaK4iycqCUrXU=;
	b=gxmMxSeMsMSXxBnBx4MerZKg5Kj/eY8pwlAlyNiUEE3CuNgusCJPAlV99mfkIZzi1QwA
	 DCCqUX/n485v4NqWCwrYgdPmZgXE/o/TouC5zik+YAP5/8OpTKdTmLQfisEHB/en69V+u
	 WI0vTrBJJWZ5y3J9d7FW83zBEO5JpLfOsXdsMGq6LUEtg+CGO7wg+vH6N77lLI2ac7tJf
	 QluWdyPISpEmxjEgmTna9gy4DFfDSdha8/qLdX0HrX8g7lSXcIg9SIiH14UmMZ7euF34W
	 wJTePU78c6NjvHwOgU7VgNbdy4LJNmRjxrz5aD3PQyFFeH+OiPN4pHcaw1VcYec4RbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="lr/dqUBj";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17DE7606A32C
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 09:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17DE7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lr/dqUBj
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so16302585e9.3
        for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 01:32:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797413560; x=1798018360; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+ShuwF9JVsR7l+jUyAEu+1G9xjSEZuPaK4iycqCUrXU=;
        b=lr/dqUBjYrsILFOSEJWTun4V/4AGjLLVh46Sxh8kweliujYGQYVXVmwviSYk9xYhGp
         ESUNCDeznZm5KTKilqD4H96Xru7UoaZ/+GsfKMvnU3vrLX0dZGck+TrsOCcs5PlajWDY
         E7eRH8vZw5B2DXZpDe7ZAZ/ffT11Y9ntE2a49PPdruvfujKYKv8xIbTuUcGUl2lg1VtN
         /UBmos3irHIJh6fGAScej6z8uK3QBS5X42uK5j9C9WuCx2DrMbgvM7z3kwOPkrt7PG6J
         xHeRfg+7gRej3ycoTv/TH+AmKR4i6Ha0rGys6Bs4a4Ub9HoM3UF+kNpbRPNNa6f6D6nV
         YpaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413560; x=1798018360;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ShuwF9JVsR7l+jUyAEu+1G9xjSEZuPaK4iycqCUrXU=;
        b=ypRXGcGQf3Va2RVWHVSDjlrK727ykob6OOAbyCfyF0NdI0YCG6+FsH9dblCaD7t7cI
         86diwBpGWC3cVDVo9enlUBNiHoubwFqHvjjQU3B5fQgiIkJRPpDJaVlXamw2cQJdu5UZ
         JIVgxdlg4eJm2ZQJdt3WlsgucpbYWnJmVCcZ9Sl2p3b15tXecKq39fexc3wF6hmb7mXo
         kn0X/LZDWSsklJ3XhgA9GXN6oEQZHXx1FtSSkp3RiZZkeemvKi1LAZBXxgbqMZiR9not
         NfMsHbLa1x1HHH2gc5yVxdlo8fWLrvTD65/ux1BcOPzuF4pglqZCYWUqBTjFelhSTca9
         4BfQ==
X-Forwarded-Encrypted: i=1; AL+hErEPL7iVdSCp4S3+vOgmQV+gdqqZEBkeubdwTTXmiq560Ijic8MaF1/iwlxHokoiNbEghWcFaTlJ9k8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGeq+B8emEC/4Hq8QFj/xJhr9JJ/kYae36m7cl88K+vrOTnjRNr
	C9KxjzPEOnxUcXPcBc34ppMfRDdw9TvpaTeyyXhSWEbuPd1+LXSfW/1Cj+9fHzg6ONM=
X-Gm-Gg: AZFdTZelSNBxe/+kAI5KgYI8d7ods+dQ7KW4wb3yhLG2nXWgZWugV0kOSEAyWPi/omk
	qBrBZ0u9ZLDOGu8KZn2T83tFVmj4H8/j7GkRGenukbJ4Vi0WtsHsjvhSEN4T5zPBAz/fnACm004
	j7dtFnIDOp7K8sEkhbqoXOVPomydp6yj1+EPTUSVFy9yyhmb34gDc/KH2L2d4/++G/P38CVKPhJ
	1wpk+Yce9npU9H1CIr+Nd5hjnKm5ES7k3ktaVhNba0Jf9eIXzjJfC3XC022eo2NiaUg3UWy/XUB
	mhK6fYNqtZSGuSGu8cgvK18jMDrFWRv3ow+7AGlQtUbxX28qV1fjRJV4lPKX85KFY/PzkLlzZwW
	oaA4hFC4sKQPRFoPVSrGQcD5ti1sE1Pg1jShSUz+CXw9nlMVekwnwKxnpSz4TBcgjO2IdCmXeYP
	s+vlYnm10yRIpBQtvVcUtLe4KhxXGVoKBqoR+SgidcywZCweSKWJn912o1OdJBGbUWPiQsdNiBA
	nhz846zeB36GqCI7XVGDVeCxY5T17rUwZzH/gZQoVNhUdUd0eTMhAIpOpg8Dl4QcPzApVXZk686
	cQ+PLNI0AXOVgzfeqrBBA9z534TkDuC3mq0ohn+XQp9pFE7pXwbYdhCi7EhwunTnI3Kuz08rTy0
	PdMPEp87Szb3dIpvwV5zSKH4QqtfJ2b4+PqtBhQ==
X-Received: by 2002:a05:600c:468f:b0:4a1:6992:f861 with SMTP id 5b1f17b1804b1-4bd934885e2mr33149805e9.1.1797413560359;
        Wed, 16 Dec 2026 01:32:40 -0800 (PST)
Received: from localhost (p200300f65f125a0899534a4ad1e99e51.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:9953:4a4a:d1e9:9e51])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm146525035e9.8.2026.12.16.01.32.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:32:38 -0800 (PST)
Date: Wed, 16 Dec 2026 10:32:35 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Olivier Moysan <olivier.moysan@foss.st.com>
Cc: Jonathan Cameron <jic23@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Sumit Semwal <sumit.semwal@linaro.org>, Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>, 
	Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, linux-iio@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, linux-media@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org, linux-sound@vger.kernel.org
Subject: Re: [PATCH v3 02/12] iio: adc: stm32-mdf: add core registration
Message-ID: <ayJaAeK_1vtuB2y3@monoceros>
References: <20261215-upstream_mdf_v2-v3-0-62589170d6fd@foss.st.com>
 <20261215-upstream_mdf_v2-v3-2-62589170d6fd@foss.st.com>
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
	protocol="application/pgp-signature"; boundary="knwwmgmpq4vu4lgs"
Content-Disposition: inline
In-Reply-To: <20261215-upstream_mdf_v2-v3-2-62589170d6fd@foss.st.com>


--knwwmgmpq4vu4lgs
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v3 02/12] iio: adc: stm32-mdf: add core registration
MIME-Version: 1.0

Hello,

On Tue, Dec 15, 2026 at 06:38:07PM +0100, Olivier Moysan wrote:
> +#include <linux/mod_devicetable.h>

Please don't include <linux/mod_devicetable.h>. That file is about to go
away and <linux/platform_device.h> already gives you of_device_id with
less dependencies added.

If you really want to do full IWYU (I'd say: In this case don't, just
rely on <linux/platform_device.h> for of_device_id), use
<linux/device-id/of.h> instead.

Best regards
Uwe

--knwwmgmpq4vu4lgs
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsiWq8ACgkQj4D7WH0S
/k5DFwf/X8eV1qVojShL1m7ZzrJfQ6cch9NIzYN1CjnIAKt33g5v24PG9AuLHd07
aRPVIAlEYKFP0xIT5cTlLQoXlqm9/rrYe9MAohyi2VKqeUTuutvkyqY6hl+C/yIQ
b128Le8789EV4uJjXnd4T66ww1kf4IQDu7mWHlfxANogTSx2R1DEoTWt20whqARe
PuHJGpOPB0O9s8m6KURYdakX1aU2IeGhlCpEiyWL+rxcHMBEU+rVHlxjvCL4/m6K
F4tTNDZ44aEYXPWuEm8JRfFOg3q0+hSxtHAp+5Q8L6oLc2dXZa84h33SUx/NOAgR
3zeY7h4phE9/CA0D6JpXKYFW1POpbA==
=bc/u
-----END PGP SIGNATURE-----

--knwwmgmpq4vu4lgs--
