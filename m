Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796609139;
	b=0Ydfco8QG2iKzXgq1pGRDuC7/H3X2WNd0O6pQbt/7uKK4Rt/2132i33jW5pFE6+KyNFj
	 SswSUxUUSlAbx7GRYfNsxyV+kKl3QWHn+EFqWtb3O/fAwRfmgWPxIZs4Nvm4RDX4kur1b
	 rvWEsDgbxpjUP3V57rtpJQgxbztx0FUoZ7IH2Fm94Bsjw/ByfHn9N+xASsctVRs21vS9a
	 jyR2y2o3qg4gTYn9Najf5xDFeNnylLSYurkdLS93EcmMIXIRKSW8yvhKDCD3HNaG1nucr
	 eQhZOftyw7mIyVaJ5LRr3OvmqmySstQKDVXx1P2fGuuCaytd2pJfFBglzAXyHDoFGNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796609139;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=FBECC2o+3SR5yl4y5jCFDHIYcNly1o9Mm0mMq2pWuRY=;
	b=WA1TWX+sV7A4tkuPtkCvuA7xUqlqNwy7JUFvnel8u4+PbxnYgh/TPFS/UO6EjBHnxD3i
	 R5sESmW43fL+dMSIEiaeHy6ttJqNG27dmq98RcPeO4En6cQr1plQbsKoEsKNaH6gnQPBw
	 UDQb+f/iWkhE9BOopYSMLZKjzyoW31BUjqPuQ96dRcq9IEd+KoPHA6/bFlgvVLJ8rnVVF
	 zvra8SrX7ZVA+2StnGET8Gx1/SGHUEM/nVTQ3iQTiD1GwUUsYUx3Gg1t/pkDjpPf5Y+UE
	 vZX07nIpg3Ik6XVQBJ9jc8XwAreYtskIcWJa3rjQFjAgMCIGXh+0srZhWh+DzjFAPeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I16G7jyx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24FDA606A31F;
	Mon,  7 Dec 2026 02:05:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I16G7jyx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9617B1F00936;
	Mon,  7 Dec 2026 02:05:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796609138;
	bh=FBECC2o+3SR5yl4y5jCFDHIYcNly1o9Mm0mMq2pWuRY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I16G7jyxnlL5E5RM0tNUG3po3xG/pH07ozw/+hv6J71xDUddju44q+kNru0P1zuC6
	 BdVKBNcoRW+48aRMVIYoQNllLDhpqvjxonIyFBQVTzguJaz17jNf0I1s0ZRY6Gaoil
	 oGYdNjak0575QgRVZ7rH/XnSzth9wBuemYGbaHjkLYi1cmhBic2uMXkELNsnn2SuqY
	 db5XkdFRsSVFiljJEpW2KdT8AofMuG6Rxcz81EzebFu1GPXm2JlhN9+7jKPxLhUEdH
	 mNsPSjD2otVewrvnq4QWUH7b2dni9kisT3Lyg99Bl8CAHDerPgE1XFRhPFstfvuO+j
	 Z3UFeG2/RYeng==
Message-ID: <sashiko-outbox-253104@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 6/9] clk: qcom: remove icc_sync_state() callbacks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brian Masney" <bmasney@redhat.com>
Cc: linux-clk@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261206-clk-sync-state-v4-6-5990a685ecc6@redhat.com>
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
 <20261206-clk-sync-state-v4-6-5990a685ecc6@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 02:05:38 +0000
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: qcom: unused linux/interconnect-provider.h includes in
  seven drivers
--

commit 922a4f26223b971467772cb633e5eb367f0dfc21
Author: Brian Masney <bmasney@redhat.com>

clk: qcom: remove icc_sync_state() callbacks

This commit removes the .sync_state =3D icc_sync_state callbacks from eight
Qualcomm clock controller drivers, relying on the clk core's
dev_shared_sync_state() instead.

> diff --git a/drivers/clk/qcom/apss-ipq5424.c b/drivers/clk/qcom/apss-ipq5=
424.c
> index 1662c83058bcb..1a2ee0ad164e1 100644
> --- a/drivers/clk/qcom/apss-ipq5424.c
> +++ b/drivers/clk/qcom/apss-ipq5424.c
> @@ -248,7 +248,6 @@ static struct platform_driver apss_ipq5424_driver =3D=
 {
>  	.driver =3D {
>  		.name   =3D "apss-ipq5424-clk",
>  		.of_match_table =3D apss_ipq5424_match_table,
> -		.sync_state =3D icc_sync_state,
>  	},
>  };

[Severity: Low]
Can #include <linux/interconnect-provider.h> be dropped now that
icc_sync_state is removed?  icc_sync_state was the only symbol used from
that header here, as interconnect registration is handled through
qcom_cc_icc_register().

The same unused <linux/interconnect-provider.h> include is left behind in
gcc-ipq5332.c, gcc-ipq5424.c, gcc-ipq9574.c, gcc-ipq9650.c, nsscc-ipq5424.c,
and nsscc-ipq9574.c (with gcc-ipq9574.c also carrying an unused
<linux/interconnect-clk.h> include).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-clk-sync-s=
tate-v4-0-5990a685ecc6@redhat.com?part=3D6
