Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234546;
	b=whbZE5KKtqnseX2V6gwmIN/8dvdMhwR/BEi+RRCeqKDwd8zy9eV1uJEQYQz6mrEB2N+G
	 nl7NDnCq7a4c8Ey/4y2CMjNRCP+TeDYdXVewsQxoV2Ue0CVTnJJmOFP6M+pwEl4ldZ9//
	 aZ94CyEZ+Pqt7FcOTR9N9lNRh5luZidk9ZnE228/WlZV1R1o9qwQoTBUExsPk4iATbJ7g
	 AlgvTlCTHOcJjncVBbQmI0HXcF0S2vIt+y0fkN8bgyhbKJxekP8BJS5+ni/dXjjdjnA1j
	 N9A6tnsv1z6J1ZIL5PE4qk/BAHE3WGErEDKfPNOKR2nzc55t85hL6Vt0EDGM+n2nxeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=oRi7Gntouw5XfMxEHml9N9Ok+/z4CyiEYhh3kYp/QVI=;
	b=NhTA9yktuWiJ7BKaJgP/YEWleIAipcPufdx1vvQ5Fztg+WzpIgjUDbgS25DfjvnxC8tb
	 zBlQ7k9N4sesLyDoENw8K5yLhx9V0LaQ9pKNjeki5TndaKa3pl09mXdRlS6M4J1A2gCMl
	 gNw1OQlvCSYkPrtwsS2UpVZBpomextuXwH+iAXnp2PdvtvD7UWaosJ25yEC1amSARZUVx
	 LTMUrvcw6RSgk6XKMZ9iY30Ze1fVCchmd2Z3d09lHO2FkkWpBWCO997PQ5mz1DmHutg+m
	 R4/l8u9gMTUqa2F32J+DTBrM/JeSRevb8geIO81DDuZIL9oCA0XzQpxqcKp1YpvHT8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=WAWsntOr;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFB27606A329
	for <linux-clk@vger.kernel.org>; Mon, 14 Dec 2026 07:49:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFB27606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=WAWsntOr
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-490d59c3edaso1748587f8f.1
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 23:49:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797234544; x=1797839344; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oRi7Gntouw5XfMxEHml9N9Ok+/z4CyiEYhh3kYp/QVI=;
        b=WAWsntOrgwBRp0daVeOqBH0hrFejLFkNpOKF4JKYs8mwuszVJKPek71xqhDESDMice
         PQ5muFA91DTIpDkPyDn46XfVM3uRT90Wem3+IUO1RdHFK9wLNTne/Qld+1ZreiRy1os3
         ha6LMIVt1VjraGC0SrkobQ0wfvvljSGvJ/mzmtIBNM2QnEfqu4zQq16WlZzYeMU7BV8w
         neM4OPqeteb1EZ0i7ehskF2vDFbq9tgU9g3GBKmYWgtK4a73+qIsmGs1ScEMO4YxRBve
         n/g9Tb/XXUs8ghTfaXjsbMDLzz29INw83i0LpR0K4pPWG1PO07Y+IvWsR7BSQ1o+gAVQ
         EJlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234544; x=1797839344;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oRi7Gntouw5XfMxEHml9N9Ok+/z4CyiEYhh3kYp/QVI=;
        b=YyM0fwLI57+Heb2JuIGYpWVK+j7OfykzyTm8ynkj7RuYvORhCae19Jw1sII1ZUhcqM
         dGMRMFDYTv130IM+mrJAyquzp2gg+4aD3acOX+TzFOfeUZ8NWnyos+dGFMu1+xZhIEtB
         8X6+ZZH+RE+YNDg7E1Am1ym0IAhW1WVTQ3bA1WIRrZ+1UxbCp4VWY2MBvAjxCGqyLROu
         tyLVgbgvkV+DWEdQvfSPwa5ZLhiV5uYTD+d2wTU8yyyS3Ezn4HXHj7L/MUTlkhSejjGi
         zs/PWVweWszor+DlrbiZLSEPgrWJsN14ECXP/EPVMWz2AENh94CkYmP0Ech9a2ew2U9a
         HoKA==
X-Forwarded-Encrypted: i=1; AL+hErFEYUQd6GOvvrq0fiyYP4RuTE7AoKjCOmbGh2LM7yYivsaobaw78TdgX+myYy2uI9/TJM1ZlbwlTqM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFC2V5jIDOPqdbmFx8iqAvD5DrFZWdmYTW+EaV5fUwizBuKMKiR
	bSoTO0O+5hqyWlGZLTKE22JPxXnR9i6iVf9jN8+R6b/OtosDFjhgFS+6W22naGwc31U=
X-Gm-Gg: AZFdTZeey0ByO1L4EKKUQ6rVrSo0bU93h2fzKqPPrf1JE3LPOcwFdtAfvgIRae7w8Vh
	JKpcOSfJaOAMsQu2YXT3XPqYjwDF/1DGZ2kmS7Wqhf4ljifa2eGQ1fyxAq7dVc1NuNjNXXA3wXY
	e5wYth9AhG2olIBX9CQqPSzKL2WHCMpe6gUHb9ZjJkfqN3FMDZUWnv/CALUb9prH+tQlJyq1rWR
	9xoiMbLTHskMugwlrnOskp4eu/PmAr4SCQiAtNsFYjAhdp76mip76vYCremOrwSCjj4nuketcXx
	DrYxuGz8rwOcEVKGipR4+YbXqUA/Z+9hlMiAJg4XH/O7vJxLjdRO5ZC7XrDFmg+G4LZ0Y8fXJld
	k0mv3UKh6rcw6YUxOC8iFU8QrwFW7fAeRU9hsJEwG9HvYtlEodzr+Fv4uV0C+7HFxyNT/Lb05sx
	1/fDEECcQiVyQ7/wbRVZceOjgdWZ+1muxGyNyJfxCvXglIcwDvZ0EH2VpYv21i38uLnHIhrb7RY
	TVWG5oZ5EkrZwqZN8EhZnaREAX4Hw27fKMOF5KR97xfPeyXVUax4pPOmndQ01EMh7AYZLhgjHyH
	RmfkR4vqqusUIKETW45vk7Uop9Wkd4c3LhaoWV2nqI016WIJP7TidP9P2p8USuHhykUyH44OV6w
	Ndcq/XRm2OB0HLxLgYNkHFrDuDbi/hIH2L9se4g==
X-Received: by 2002:a05:6000:40c8:b0:4e7:4fad:79fe with SMTP id ffacd0b85a97d-4e74fad7d0bmr2582296f8f.1.1797234544163;
        Sun, 13 Dec 2026 23:49:04 -0800 (PST)
Received: from localhost (p200300f65f125a0831d83aaa8f12df2e.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:31d8:3aaa:8f12:df2e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d9477sm8193528f8f.28.2026.12.13.23.49.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:49:03 -0800 (PST)
Date: Mon, 14 Dec 2026 08:49:01 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Eugen Hristev <ehristev@kernel.org>, Chun-Jie Chen <chun-jie.chen@mediatek.com>, 
	devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 3/4] clk: mediatek: Add MT6983 I2C, UFS and audio clock
 controllers
Message-ID: <ax-fCPykuf7e4RJK@monoceros>
References: <20261213-aries-clk-v1-0-040b3aa93f07@yahoo.com>
 <20261213-aries-clk-v1-3-040b3aa93f07@yahoo.com>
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
	protocol="application/pgp-signature"; boundary="2afcedp45ecf4wqz"
Content-Disposition: inline
In-Reply-To: <20261213-aries-clk-v1-3-040b3aa93f07@yahoo.com>


--2afcedp45ecf4wqz
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 3/4] clk: mediatek: Add MT6983 I2C, UFS and audio clock
 controllers
MIME-Version: 1.0

On Sun, Dec 13, 2026 at 02:03:40PM +0530, Venkat Yadlapati wrote:
> +#include <linux/mod_devicetable.h>
> [...]
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h>.
<linux/platform_device.h> already provides of_device_id (which is the
only *_device_id you're using), so you can just drop
<linux/mod_devicetable.h>. This is needed twice in this patch and also
in patch #2.

Best regards
Uwe

--2afcedp45ecf4wqz
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsfn2oACgkQj4D7WH0S
/k4x1gf/SNq2nflZwi/gYdjGZChIn4yLgY7x0NXisbgMijPkTSSYYMBEd5tZEPTP
pOeYn3ze34fgWSXAI29KoktVEs8P0pVlkbpQMfrmwm72INa7swRbMcqh/GY9xlfI
1q23NXvqskCBA5W+SlVoo+tG/f/4y/l9kbLTyqY4hxAV7B702j6sb8CDpl2LKXOv
Ar/pr4sHJt4zS+oX9KiWfKuyhUwt8vjhDGG9MgFxBeMZbvpvCfqOGv8f8tpHFQOr
enA+FeU3PZuMC5PK/GfL3DudxafZmuVcewfoAxVv/D71gFpkWLM4S5xTkIs8w58a
FEtnvCMJLaHGRB4chduOwcJFuZVBZw==
=F0Hv
-----END PGP SIGNATURE-----

--2afcedp45ecf4wqz--
