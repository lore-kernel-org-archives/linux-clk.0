Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607999;
	b=veuNC3UW+fKK9x1SlCk4WTjK3C36g19K20e95GGyw/knQfW1BLzFqdX6vS2acmbvV/RI
	 WC3cs+JsPn7IwiZLNaSablv+6e8R4H21pAE6BHEsruinN4E1jE2zyGjblVROnK3s2T3BI
	 VkvwU4DWPzZdDExvrhg92DbvGoN6i0ki0YciKJl/b0U04QMP46RL3/HBwSGBYn4WxA4Es
	 GjZBk/0WjO0GhZgQxPMCxFCE2koGWIfMbRNL7BXMpXtqtn92C7ntytCICXzwJ+WGTb5Or
	 uxcf03/x0Z9P7Zjb1W1L1bM0wmi7BniPn+9JCmrq+aZlMeJc79jChpEfqQ5Z1cUscIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607999;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RyshQktn4aSFhxGv+KDqVhwPd+FOcVcdoAZsFu4MmC4=;
	b=w/Fxe6Ed0D5jWjRAz6Nw/O5zSkoGM0r/23nr1NCg0Z3rm2NIve8d0Uf891RhvlaXjRft
	 Wg9HbE7cme4vCHjIBDx1qI2iOLTOP6hCZU4c0y8Fa7AVNWlRjGLnPZs46+1Fo+LnvfMCz
	 5qguDRlf70wm/SHdhDYD8UqlDAbp+tWfr8IeQ8B/gKnkEjiSaYjqYFT6ERCkVtP1lcnhs
	 H2S1HfV0ZjCtHyqNLjDwD6TaHpDKl+gzAAKb1ghZ0027f2rJa/o9IU/mkZLMXjX71zbC9
	 JMg4pbGgciQFzt18ey02s4NfVyGyo/apbLkok12ySR6AlLHfnTN7y2fQjQJ8u40jcqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kd0aqw0S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23EBE606A32D
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 15:33:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kd0aqw0S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4C761F000DB;
	Fri, 18 Dec 2026 15:33:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797607998;
	bh=RyshQktn4aSFhxGv+KDqVhwPd+FOcVcdoAZsFu4MmC4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kd0aqw0SF8pG0L49LSn750pu7QYoy1xzsAyCy32Sn2gb30lIBldkDbAM+hot0f3Hl
	 Ky/EwKn+W87rFynkmQRJKT5CGwSX5iqO/uQRvH3kyIk1/4WTqnVVVE2+ZA3OUAdWyj
	 R4qYbxevMip/Zm4QN4Z88+30AA9+TYmkQbsmEUnQDeU1xXdOSMXk9uOmDARHKSSDvT
	 LJ7SMLya+QjpGk0J6p3hNoLtkEg/pj9qQhF3v5qWPbKILmJp7CCnq19RyutXDhjrzS
	 y+unit3N4rxqJzU5CDlLg1aqGNL5JY1u0hJoWYxK+d8u11+2azGDSfpB7XFSBlMWMW
	 tW0IYU4b5mcSw==
Message-ID: <sashiko-outbox-278035@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] clk: samsung: clkout: add Exynos7 PMU support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261218-clk-exynos-clkout-exynos7-v1-1-eb5dbdfc632a@gmail.com>
References: <20261218-clk-exynos-clkout-exynos7-v1-1-eb5dbdfc632a@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 15:33:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: samsung: exynos7-pmu match binds 0xa00 to incompatible
  fallback SoCs
--

commit 761b1b4e1e1b968494830619ade288af84b5c6fb
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

clk: samsung: clkout: add Exynos7 PMU support

This commit adds a "samsung,exynos7-pmu" entry to exynos_clkout_ids[] using
the Exynos5 clkout register layout.

> diff --git a/drivers/clk/samsung/clk-exynos-clkout.c b/drivers/clk/samsun=
g/clk-exynos-clkout.c
> index 2d65f86e5d489..0f43aaf48b759 100644
> --- a/drivers/clk/samsung/clk-exynos-clkout.c
> +++ b/drivers/clk/samsung/clk-exynos-clkout.c
> @@ -75,6 +75,9 @@ static const struct of_device_id exynos_clkout_ids[] =
=3D {
>  	}, {
>  		.compatible =3D "samsung,exynos5433-pmu",
>  		.data =3D &exynos_clkout_exynos5,
> +	}, {
> +		.compatible =3D "samsung,exynos7-pmu",
> +		.data =3D &exynos_clkout_exynos5,
>  	}, { }
>  };

[Severity: Medium]
Can this match incompatible newer SoCs that use "samsung,exynos7-pmu" as a
fallback compatible?

In exynos-pmu.yaml, 11 newer SoCs (including Exynos990, ExynosAutoV9, and
Exynos2200) list "samsung,exynos7-pmu" as a fallback compatible and may
declare clkout clocks.  Because exynos_clkout_match_parent_dev() calls
of_match_device(), all of them fall through to this entry.

Those newer SoCs use a redesigned 0x10000 PMU layout (for example, Exynos990
and ExynosAutoV9 move SWRESET to 0x3a00 and relocate PMU_DEBUG/CLKOUT away
from 0x0a00).  If a board DT enables clkout on one of them, clock operations
and exynos_clkout_resume() will corrupt an unrelated register at 0x0a00.

Checking that "samsung,exynos7-pmu" is the primary compatible in
exynos_clkout_match_parent_dev() would avoid binding to those fallback SoCs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-clk-exynos=
-clkout-exynos7-v1-1-eb5dbdfc632a@gmail.com?part=3D1
