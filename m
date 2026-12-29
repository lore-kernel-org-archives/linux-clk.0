Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798553062;
	b=be9ziB3C9RqpsMd9+bj49ZhvTcZ4iX01C1h1FHJOb7aPL44O6Aj9klAdADbCIRTIImWR
	 M1IWZBwsIl7evnfFBX0tGAZnIKjvaHe9r1+6oJ6SagOoJK3G30ZgS7g6A0v3FMRX1JDOy
	 +JF19S3kpmulxGQJWY+8rl0Sh0C/AkCKtP9unNYPzvb1gpPJ3ZZEZTZOegu+yOg/LVQdb
	 +AsWqsI4B2Rf9j4pCnE3Fu6l9b8Ib7dg5plUYXZD4FLHTNyHGXHzYa7r3gY8EJFfo2WNR
	 H5IiazpnJHr9uNynUMNJF8KRU3R6YdlFkgs9UYox+rifACtSteDfmkXumi1g/7CUQSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553062;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UJjwZ+c4vNGOGNCtkUF9b78lWgGRyByWMOkHPQEnY7Q=;
	b=emOqC9pm1NZC9CmckoGRwfchol7HF+xxjABo1EMhFR3EyT4Gqo/HZ9VghvVEw9B7iwAY
	 siMtSGEAfpD/HSTERjhVGXq4zEVGtKVLkwOIEHPBk951deBPuS0MKOco3xjL4VaB84ofB
	 K1RnicJlSXgs47WWkHKiJSBnts6VSjb1/78Xtz5opBAhA00HGwfYMDSGCZJ5FeE+H6Tyl
	 1ZOVzv8TpuL8igjVwq4m5V62gupOU/UlcUFwAeyun8Dcrl6TX58fEq0r0ErxHdqXSfwN6
	 gK1BEGzedQK725EeR3rpUcDdihi2i963Q/wbw9rc3pDmuE0EZzHwVpJqb1LzTFjHSJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g2+QIwUM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D58BB606A682;
	Tue, 29 Dec 2026 14:04:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g2+QIwUM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A72C1F000D9;
	Tue, 29 Dec 2026 14:04:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798553062;
	bh=UJjwZ+c4vNGOGNCtkUF9b78lWgGRyByWMOkHPQEnY7Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g2+QIwUMhjc/XgTc7mhO6cKN83FYovehMHOJH0Ab6ZzZF681VGxTCzokEY1qtX3Ez
	 JLMdN65g4xUNKbxAunvSx7fcE2kyl9JzXxefIb7JPl1w/foCl5o/cowHrGUseQDmQ4
	 43JZeT7GeGq/orRiR+7kjjQPedAmZHZbaOLrhQaxR26fVjc8Szn2RFE/hl5dXVbY+I
	 AtcsIRCrMeM1iUWEGwU+Kdgrg/g51flSnPOWhJBFlyKxX8i6ZCiMD8eMvKTg7xe7UA
	 11BBVgIpoJ+Wh3Zi1ZfCykePgMviHRRQLwuuD23OvdOu858S78NIIs85qKAj5gpqxx
	 WkMwVC+AIK8bg==
Message-ID: <sashiko-outbox-291618@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] clk: ingenic: jz4780: fix indentation of
 constants
Reply-To: sashiko-reviews@lists.linux.dev
To: "H. Nikolaus Schaller" <hns@goldelico.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <1fc4f4c8513939ef7b90231ad66b4378c0dc0348.1798552801.git.hns@goldelico.com>
References: <cover.1798552801.git.hns@goldelico.com>
 <1fc4f4c8513939ef7b90231ad66b4378c0dc0348.1798552801.git.hns@goldelico.com>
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
Date: Tue, 29 Dec 2026 14:04:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: ingenic: commit message misstates 66 register constants as
  75 clock IDs
--

commit 1d14013342c956e933adf1551729ff381acfcf4c
Author: H. Nikolaus Schaller <hns@goldelico.com>

clk: ingenic: jz4780: fix indentation of constants

This commit adjusts tab indentation of register offset and bitfield constant
definitions in drivers/clk/ingenic/jz4780-cgu.c so their values align at
column 41.

> The patch adds the missing or removes extra tabs so that all 75 clock IDs
> are consistently aligned at column 41.

[Severity: Low]
Does this description match the diff?  drivers/clk/ingenic/jz4780-cgu.c
defines 66 CGU register offset and bitfield constants (25 of which are
re-indented by this patch), not 75 clock IDs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798552801.gi=
t.hns@goldelico.com?part=3D2
