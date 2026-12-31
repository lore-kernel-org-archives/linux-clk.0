Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798679953;
	b=Wd4OTPN75Z4V5CADADrFHot5AIUQYTAh0NbnEt4S1IM++zWUUUJyBG46yJC4DTOCiOTE
	 thgeGzLMnRh+9+aX9q50Tkx+7f9M8rwNwAeMHLLUo5xvlTa1Fe6Jfdr/TzsH0hUjNXSZX
	 a8IH+LWnWUczM4Y4kjlH/sjnMpH7RCVWmdqs7W88yAHuhzpmP1jY1Vl0wyjg/Joik/FvF
	 bZmEVUg+NFRtkrX3uNKdLb6SkO3navSSmFMrDQkL0XxLWS4UmHbjJR55xuPrbN3zllF+e
	 wAPT2bkiPOvZpeVA8yVDQGPLauuyy9jn7JH5wVVTiMp8G0A7l3q2ZS+x7dBLOkiwC9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798679953;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GDoPUhy58PnH7p2yZd6i+KBrJ6yUmOKKnYyDrTcGWZE=;
	b=lSMEE2MObNwjAvOCGuhuX3PblnhkfJJWrqA4o09Zlrmmcq4CtU6kgpHYnMb4lG+gC4JD
	 p6Q11nvUOXaMc2vYQBScPIGQXJtdORJsTrH5rBdlfmiciNJPjpOlos7KHDyYfzz6bW5iG
	 wfHR0Z90Y83PLqn67n6P2m+HKfUigTk7+9478hWpVWV+9NiaQRebiZFMwnB4HrIOSAg56
	 0LriB3qlKnwRbZG2zRkzsjw2cU+gx+zIW+2HuBMqqNjFq4gTAoewPFhIRRagTUaXvehV4
	 00F6c9R8pQYtkXnlbH6wfzCqa4APaxXCEdjzS9LgPenDf2XW7H0WhDf8OD+HD2sxBvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IuHDSHtZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 676A5606A31F
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 01:19:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IuHDSHtZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 239FA1F000DA;
	Thu, 31 Dec 2026 01:19:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798679953;
	bh=GDoPUhy58PnH7p2yZd6i+KBrJ6yUmOKKnYyDrTcGWZE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IuHDSHtZRX8Za4ZTwQ30LQOftZU8F3D/pOp99Ng/8pQLMqPjoUSHU13akhKDCfr9A
	 2xN1YrGPGy8ClS4P+ZAADCgQtfGYxx/U832J79qA9Eynm2eMqCco3yVSB4OY/gEMiQ
	 Osrh9yXXkvxyJhHb8znQHPnLdDLCDFSEBRWeYqDKI4Nm6K96FekgExbZ00C5rbMmUA
	 66O6qGOFITej9xCwWAlo0vro8U7fOKP/7Hr3YXSlqsbaHbRktsZNMVbMADblOuzc5G
	 q1aQew55161sUpyAYuYOuWCJScExtyBojRZkmWbulTlsv8XdS0EUJhshkKykZE2WCs
	 0lwrfigI3O3mA==
Message-ID: <sashiko-outbox-293458@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 22/25] i2c: cadence: Keep master transfers out of
 pending clock changes
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-clk@vger.kernel.org
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-22-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
 <20261230-submit-clk-parent-abort-v1-v7-22-6d602ab83f8d@gmail.com>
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
Date: Thu, 31 Dec 2026 01:19:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] i2c: unmarked read of adapter->timeout after WRITE_ONCE in
  i2cdev_ioctl()
--

commit efa9d0d334c086a9cc35bb1a91cc0bfd54a62c3f
Author: James Hilliard <james.hilliard1@gmail.com>

i2c: cadence: Keep master transfers out of pending clock changes

This commit coordinates Cadence I2C master transfers with pending clock rate
changes by draining active message batches in the clock notifier and waiting
for pending changes before starting transfers. It also marks the adapter
timeout store in i2cdev_ioctl() with WRITE_ONCE() to pair with lockless
reads of adap->timeout.

> diff --git a/drivers/i2c/i2c-dev.c b/drivers/i2c/i2c-dev.c
> index d219eb89f978b..84ba6d9789202 100644
> --- a/drivers/i2c/i2c-dev.c
> +++ b/drivers/i2c/i2c-dev.c
> @@ -494,7 +494,7 @@ static long i2cdev_ioctl(struct file *file, unsigned =
int cmd, unsigned long arg)
>  		if (arg > INT_MAX / 10)
>  			return -EINVAL;
> =20
> -		client->adapter->timeout =3D msecs_to_jiffies(arg * 10);
> +		WRITE_ONCE(client->adapter->timeout, msecs_to_jiffies(arg * 10));
>  #ifdef CONFIG_I2C_DYNAMIC_TIMEOUT
>  		client->adapter->user_timeout =3D client->adapter->timeout;
>  #endif

[Severity: Low]
Can concurrent I2C_TIMEOUT ioctls trigger a data race on
client->adapter->timeout and client->adapter->user_timeout here?

i2cdev_ioctl() runs without holding client->adapter->bus_lock. Under
CONFIG_I2C_DYNAMIC_TIMEOUT, two concurrent I2C_TIMEOUT ioctls race on the
unmarked read of client->adapter->timeout and write to user_timeout, and
the volatile reload can copy a racing thread's value into user_timeout.

Storing msecs_to_jiffies(arg * 10) in a local variable and writing both
fields with WRITE_ONCE() would avoid the redundant read and the data race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-submit-clk=
-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com?part=3D22
