Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591634;
	b=KYsc6h/rCliYYefSd6oT/4DOp3uZesFlW9eE+HJDVHry7uwep3xx/cOqLarxYfZFAcXq
	 4xR3jkpyxbZojEzDfXI6Nvrnq/qsEVQvkCEAt1TJ+sh9sN8+MceMwhfc8/u6nzMn7oUj1
	 Ow1jKydtehUYq+tWLp9b+f6Fc50DKgaGsi3DQFXc+6T7j1FjiHlspytqtSTFax+DCPbhe
	 HW5w3uDlT/43U99i9+sUOJ1R6pE2XUU8w4Q/U7h5euKUqokq1QDhO+lNoX76Pt4CVriKt
	 Au0yl0x/JiYUw0RjFCTDM0EH2GN4qCXc7EZGBjsxCnVq8Ma26QzlaV/zGeYyxwf0dfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591634;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Pmjqdo3IxVkBQtkHab50yVZjEKuC/3HvhUj8rGKi6lw=;
	b=z3oeSo2fC9yzy9QSqV2uXrW2WsfkHsCd1EaSMbQ/zbwj2Wk+xPmRd0jkw8l836QFdQUi
	 LqYjIBOa2wf4YTuL/F8cegwRioe1ZjlVUWect6x1NigIHIjCdCH1RfcTKWXdmpeZAJnuJ
	 1k5G4z/PSPHkdKi8wXlBJBoZiVQobZ7n1LhRFIZNz/cj3RyMtsZoUsGMfBU3eVbLJRHZ4
	 odZFFh+hEm4Jv2g1bXoSfTjA5LkpEaJloRsgTxXVfQLyK/i1hVS59tM26ia9s6GhrIh0p
	 xgPaikVF2QUzAEEn240D8lGCe7wUTFYLIyrjpB1Ll6f8VSzNUsfOAi6k3AJtO6wov9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MhT3kxZQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A524606A339;
	Fri, 18 Dec 2026 11:00:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MhT3kxZQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AA341F000D9;
	Fri, 18 Dec 2026 11:00:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797591633;
	bh=Pmjqdo3IxVkBQtkHab50yVZjEKuC/3HvhUj8rGKi6lw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MhT3kxZQ1hWhWAQsWbJV6JaQJLlRvs6ciDU3o/hZ5QaofKjkhsNwEttL4Ks7mXLpv
	 BmKEyl2wlVQrAZ6BvAkFmDnQOdNEl3gKspGpLGXTY9TgkJcnSDvxUrG0VVKzdhDRLo
	 DXDt6XGvbEJQcnEUnmmrtXPouNWb6Ar3tQQEn8g3wIwZnBXCcKdDIjRPcNOT78XyXg
	 yo6R0ffCSrH5Le3XN/zi+sypIAaggxz3IwCcEvmt8uQWsnknxg/53yDHzHkNs69Vq3
	 p2RL0r6TEgAMrhlBA5GgNYMOQRFIY//yGwY+REwAGuFiYaVQ3SrvPxGncjaoM0fRa6
	 IN3JphBOEkMfg==
Message-ID: <sashiko-outbox-277395@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/8] clk: qcom: camcc-kaanapali: Add MMNoC voting for
 camera titan top GDSC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jagadeesh Kona" <jagadeesh.kona@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-1-b4865dc93199@oss.qualcomm.com>
References: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-0-b4865dc93199@oss.qualcomm.com>
 <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-1-b4865dc93199@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 11:00:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] clk: qcom: camcc-kaanapali: missing Fixes trailer for bug-fix
  commit
--

commit 184a25c751f9a1020d6e4d1a6212b85048d63c71
Author: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

> clk: qcom: camcc-kaanapali: Add MMNoC voting for camera titan top GDSC
>
> If MMNoC collapses while the camera titan top GDSC is still enabled,
> MMNoC can get stuck, causing subsequent bandwidth requests also to fail.
> Fix this by explicitly voting for MMNoC bandwidth while the camera titan
> top GDSC is enabled.
>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

[Severity: Low]
This fixes a bug where MMNoC can get stuck if it collapses while
cam_cc_titan_top_gdsc is enabled.  Should this include a Fixes tag for the
commit that introduced cam_cc_titan_top_gdsc?

  Fixes: 92aae35f667c ("clk: qcom: camcc: Add support for camera clock cont=
roller for Kaanapali")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-camcc-tita=
n-top-gdsc-mmnoc-voting-v1-0-b4865dc93199@oss.qualcomm.com?part=3D1
