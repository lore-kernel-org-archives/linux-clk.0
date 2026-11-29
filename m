Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795981358;
	b=E80cOBv95HFs/8gAiJuqvAGr0vvQIocMsT2dW1hTB/zNWwKxwc7xdmGLcpyAlvhTu85o
	 IXm+9IHH5TX15mruK+8Fog0xkW306cxeycroX+iKXctH3B84+Z6gE4h7sZPN8GQ7yDh0x
	 jEN11JnBhj9E8OfITFbTGa8KOvAl02NAjbEUTo5U49H9QK/9fzKABC08073ZEkTjLvw9j
	 ZhNxWk3vqOzGlsnjKu889Bqg6e+yvBEK0k4krPWB/GLIhGqoJHXbI22AnMhOCN8hCO8sj
	 8A5QlGP5G61Nl0RVbQNf4BZS3XqI2EjUg1MFteTtb2GMWTQPbE6/zu5zykmAWIyFX7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795981358;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=jqg5aCuASk83Rd+MuQ9WJ37RfBbOcWdnxov8/GxuEJo=;
	b=XCLvFr62bywy7foiK+G1zWNKWw9QCkH42yxylU2PDzc4QbipDZ6k8LIWPZKiOUAjfyDz
	 CYfld5zNFWtmbOKtoX85WtKWo9gXD1oyJptbnSqMXiD5nkCXgv7BSphwNjOeuYyRKINWI
	 ebXJoZDsBro6Z17oDPJgljJ6LCXhhoAtTi+VW+KTRge64WxxMjjLyXMS7kFeYfWMP9RsJ
	 L51AfCd4OBlcKXAE3sUPMEHKejRggTqueTRnoLB/xBCfpyfCI2ZpDV2oZNUJ4YN3SUnlY
	 NggEyru76Q7MClziUFyxelC0OiSn7xpVkKS/WibQYClAuzF+MKvkPuskBYTRZADbpEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jKDAS5wP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9121F606A31C
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 19:42:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jKDAS5wP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 598481F00897;
	Sun, 29 Nov 2026 19:42:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795981358;
	bh=jqg5aCuASk83Rd+MuQ9WJ37RfBbOcWdnxov8/GxuEJo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jKDAS5wP1/g0nj58f4JBqX7bFqQr/fXNLkzv5/2eQGfeB9JbU0/ZiwCPMXa/vVVJX
	 eN/I3Fcth57ITqDk+Gp4ZAVTa5b7rWPS8tw+cNbbDuVLVnMyoA3sp6KmbMgZafY84w
	 qAPTKOoZLhN7Ylr4UMLTZ1VkXgIaHvRPQzJDOTRvWarhFmCWk70Ihpz+JompTj5sps
	 UpCVTaq/ZIVgNc627nwBH2fR+tLIKUsLux3JLPwEnWNi9nocJ4Vb3toLbzi4pGMTGD
	 s0+Ers1So1+Db/enafSOp87G66nlfa3u+B9TIwN5HQFaxBIdxeRc/RYQKca9zaxc69
	 wwv1R4R0cUBTg==
Message-ID: <sashiko-outbox-239977@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] clk: samsung: exynos-arm64: Propagate CMU resume clock
 errors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiawen Liu" <liu1298662399@gmail.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <179598033933.2.16274950563244133260.pattern-ext-106.14@gmail.com>
References: <179598033933.2.16274950563244133260.pattern-ext-106.14@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 19:42:37 +0000
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found no new issues
in this patch, but noticed 1 related pre-existing issue it does not
introduce:
- [High] clk: samsung: ERR_PTR dereference in exynos_arm64_cmu_resume()
  [1]
--

commit e3d194f1b1626249b01718daea54f9d69a2fb097
Author: Jiawen Liu <liu1298662399@gmail.com>

clk: samsung: exynos-arm64: Propagate CMU resume clock errors

This commit checks and propagates the return value of clk_prepare_enable()
on data->clk in exynos_arm64_cmu_resume() instead of ignoring errors.

> diff --git a/drivers/clk/samsung/clk-exynos-arm64.c b/drivers/clk/samsung=
/clk-exynos-arm64.c
> index eac59c8df6fa8..e7e88df15e53a 100644
> --- a/drivers/clk/samsung/clk-exynos-arm64.c
> +++ b/drivers/clk/samsung/clk-exynos-arm64.c
> @@ -359,9 +359,11 @@ int exynos_arm64_cmu_suspend(struct device *dev)
>  int exynos_arm64_cmu_resume(struct device *dev)
>  {
>  	struct exynos_arm64_cmu_data *data =3D dev_get_drvdata(dev);
> -	int i;
> +	int i, ret;
> =20
> -	clk_prepare_enable(data->clk);
> +	ret =3D clk_prepare_enable(data->clk);
> +	if (ret)
> +		return ret;

[Severity: High]
This problem wasn't introduced by this patch, but can clk_prepare_enable()
dereference an ERR_PTR in data->clk [1]?

In exynos_arm64_enable_bus_clk(), clk_get() is stored into data->clk
before checking IS_ERR(parent_clk):

drivers/clk/samsung/clk-exynos-arm64.c:exynos_arm64_enable_bus_clk() {
	if (dev) {
		struct exynos_arm64_cmu_data *data;

		parent_clk =3D clk_get(dev, cmu->clk_name);
		data =3D dev_get_drvdata(dev);
		if (data)
			data->clk =3D parent_clk;
	}
}

If clk_get() fails, exynos_arm64_register_cmu_pm() logs a warning and
continues registering PM, so a subsequent resume passes the ERR_PTR to
clk_prepare_enable() and crashes.

[1] https://sashiko.dev/#/bug/linux-d237d28a-7387-4379-9bf4-331a7052082c

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179598033933.2.1627=
4950563244133260.pattern-ext-106.14@gmail.com?part=3D1
