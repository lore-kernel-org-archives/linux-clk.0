Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247639;
	b=wNsjUWVVXVUeUE8f22XtRqwVyt9+i9oBA55Ho6fDTEbPhLQeVCDH7GJKjpmRfXGz9ZGn
	 UyBpYixNtykPcbVfO6leTUv3G2kTxLe/8xiayKDb507z+3Piby8AdzTVRBkI9Oul0uFUN
	 MbrVZ05Z+AFkLFRSvvfCz1a990YcJ2LIKIdz8QgQvmT5GgpcuPbzmRQgPLHT5hTss5j4G
	 86DzokEcIUnj34LVpBFGhIZ3kf9TOlTanfq2l0Q6/wG0J1tSqFVtWduiEdsesZaA+OSPR
	 2XXw5GjFa/6Dw4q2mbLRI3Jb5f8mNFaaN4hy20QGie39fvmoPHP5QaOaLJOEfwi7FEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247639;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hCoYiTGVqWP2gY9KmVohB6RgRiQYrwbVQquM8c/1Q7E=;
	b=kldqanEoe6M0Ob9aIDOYyd0mkl/9a8ADx8aQ4D/YeY9ARJEwfzeOW0s0jTe+XV1McRhB
	 1zt38VanSmFffk82PQbshV3T5aWX8Dx8uktJDRw9BDSyyHxUrKPOf14MDyRqnKeeB4OOD
	 35fd55rckHR7jVmmmkYduN2BUuGboXFtl6/hwMFrts2sYYq+Afmo9JN5RS9qjaZA4qsHj
	 YxawCZmfa6pFJDucdZBVtJYyLMicH8UvutzH70XbsEQYAhAQAMLtDAOEqDjBRaD43nyNP
	 W3Kr0Oi2NgEEzyaQdP8/WgOtc8kCdWYIoOXXf13regSqG94AhuK5d8T+G6iS6QKIdgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d5nvoh3q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1D8F606A68B;
	Mon, 14 Dec 2026 11:27:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d5nvoh3q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EB251F01563;
	Mon, 14 Dec 2026 11:27:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797247639;
	bh=hCoYiTGVqWP2gY9KmVohB6RgRiQYrwbVQquM8c/1Q7E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d5nvoh3qGH/mvXp9CUHeHKyrNfV9vdgl3j6+fCBhfZx0sqDN96m/hdcSYjusSzax1
	 eMs+ifzw8phprReLI8LGG++fopc/NaU8txwv39Lt2G664qaPsnJpu3NQPWF13uIExS
	 0flYKVIELk+W73DCrINrD8cs0pGFsThzfkIHrKhK115k03KEcnH4DN4Z7n1qA82H3H
	 dA8IMFiGI9u6JfQkNuZXS3epiDCHZnxJEPWvsZgQOMvnSn/2RqfQBBuOcmOnwebnZC
	 fatb7CKxrN2SD29jj+ggXvPsKkFSMPx3svAc3PHZUgqtt34rfgh7sSLCGCakK2kWIp
	 o079FHGvvUqnA==
Message-ID: <sashiko-outbox-268435@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: clock: hisilicon: Add Hi3516CV610 CRG
 bindings
Reply-To: sashiko-reviews@lists.linux.dev
To: "Liu Yufei" <lyf98405@gmail.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-b4-hi3516cv610-clk-v1-1-037f7a57bbb3@gmail.com>
References: <20261214-b4-hi3516cv610-clk-v1-0-037f7a57bbb3@gmail.com>
 <20261214-b4-hi3516cv610-clk-v1-1-037f7a57bbb3@gmail.com>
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
Date: Mon, 14 Dec 2026 11:27:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: clock: redundant word bindings in patch subject
--

commit 5973a8d00c2ca81f8fc424c191c3562717833699
Author: Liu Yufei <lyf98405@gmail.com>

dt-bindings: clock: hisilicon: Add Hi3516CV610 CRG bindings

This commit adds the Devicetree binding schema and clock/reset ID
definitions for the HiSilicon Hi3516CV610 Clock and Reset Generator (CRG).

> dt-bindings: clock: hisilicon: Add Hi3516CV610 CRG bindings

[Severity: Low]
The dt-bindings: prefix already indicates the patch adds bindings, so the
trailing word "bindings" is redundant.  Dropping it (for example,
"dt-bindings: clock: hisilicon: Add Hi3516CV610 CRG") matches DT bindings
subject conventions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-b4-hi3516c=
v610-clk-v1-0-037f7a57bbb3@gmail.com?part=3D1
