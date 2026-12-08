Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796709230;
	b=YYaueXDk+s3OiVOYrV8gcrkGeKinqAyyUFTHWRsXxFIiOjSh5gkSyC61cgdYD/uR6mNF
	 Bz88V+TN6MtBTxIN0RGoY5r2G78fHPGx35HyXn9mFkF2gKv9sj0UUWNYWNTsnJH9tpo9p
	 nmMyx0i6mRoS4ESlIcPU040zp+MfsX7Xs2FZaNMwAdJec5+wdOWTPwSj3FAjjQdjfc9uW
	 ISfarSoXa/lLu2v0/dO1mMK5+bIJQp2HSOWtEZeT5nNQiyRRYOXUW8dk34RxBlkZ8FjKF
	 jsqgsiZBwEe7LIfaFtIla8JhIsrt0UC3u93LrSxboryqEv9DhlAsYJGAX8ia+tud+jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796709230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:In-Reply-To:References:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=GL+DD62Ll2wM5Ex8I+8G5ARw8afTtWDikVhM36cvtlw=;
	b=qxds6jr/49Iot9fGjogWFbM7xnRp9ZOe32bejytjzwZknv3bIzvr+xY/+bkGDEdAnrYb
	 SO5s3jDzYODtYyQYELG6jZO0IL130/7Fa5RuLiUXZRV1jCu0vm81buokcv1971jM6KZh2
	 IYOTZxDxFx8JAp5yvAFcyIk9qCqsGd0qDcAk3ZAmwV/i2cv6kA67YOO6Od7lsAZP8kqX1
	 1dEOPZvFkTK+N7IiCfZFsZvmrhB+cCtWQkX0VzHupJMrPD58+In+QcubyQ1/NJkp5+0JR
	 RRA09uSN7RNzy68juBiLZSpufZi+1QUTf8Zg6Ahccz00/bhUqBSF0hFPRS4DadwMS3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ktji0vn4;
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D90C606A32D
	for <linux-clk@vger.kernel.org>; Tue,  8 Dec 2026 05:53:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D90C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ktji0vn4
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c3959a7dd4so1154326e87.2
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 21:53:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796709229; x=1797314029; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :references:in-reply-to:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GL+DD62Ll2wM5Ex8I+8G5ARw8afTtWDikVhM36cvtlw=;
        b=Ktji0vn4F5IxdHQQCTXK2UF5WCu0lbHrx7XJKXnyQlTrLQjMEhaqFZu6gmX3jkbUNX
         9Eqgrhibu/GDk/NOWuZ3UgcFB9bY9slgxJjL8+8eSAI8YPNT5jtch9K3e6gM8jtEGsIw
         87Ch3+EKNWs84h3piSMXNEi306aCR0ljQQ7ETI29dtKhUf17T7QOwExYgc3PQ5If209j
         44y0pBT153H/UhPBeP++Utl+Db2B8UFWSIIHxdq+nWkOQNF6GC5EnNThnLdYocStsjAM
         x5HWqkls9fnkvqwIZ+cV95DBkSvhOytqxXUCJ4fyDg3Ly4pMBVU15eHtsubz3tP0zkcY
         KANA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796709229; x=1797314029;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :references:in-reply-to:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GL+DD62Ll2wM5Ex8I+8G5ARw8afTtWDikVhM36cvtlw=;
        b=x4cV7lG88UlpXk2CoHNpvkBVndaAst4ukoM0sdJhf20wUmdVrlAPpZjnmDbpD6NKZQ
         DbWz3SrYYpC2Unz1VfhftSHKEpyirYSnTc7WWhmVFKonGs8AZNBLNU+zcGUUQ6tMFqEw
         DE8D3QS9MJrz9wXYBWXVoRcqx056Xv7EYDjYwhNiIy9ANfWwIhtJS+VTAHl4wUtaV+G+
         xzrx+JdHdcN7vorYCLHNSIqE4XFCcwstEzI1OnD9RXB5tM4YxAns4tE1TpSn5q3yXkZE
         zSuO2MvbxpiF4sErBgComK2HWbw2vFT8QX/wsEHD8Cy/J2dyqz8iRKMwFeZITalDLRoo
         J84w==
X-Forwarded-Encrypted: i=1; AL+hErGze4z4UtamG+3lt/putchfka9OcBGG8uXt1XkzJ3k76Mln6Grvyk16P9BxUoVEIgfzWsJdXQHnnJE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfnjByUs9aEFNZrVgCiEvziUuyfKi6jKtuazOhkIB0X5PYSp3q
	wyv9BV+fmTPzbJbC0VUJdz2jJtq07HFqeAsq7rZySJb3hnNbtUvg6r1N
X-Gm-Gg: AZFdTZerRW7JXEf3EHxvUmKzysHnyL2BmDWswoMyEcpRk5sTJmJASRWfaEly9/eeNrV
	CoBagie7IvEatDXfFM/s4n+ouyKnemxRZpCBanq6UkHnVG2S7dguLNrYT2vDXRhKDOpHkWErBhx
	ewKM3LHD0RJPJ0+QydVMJgXmc9WroDws6TPEyW6lLXtHKYYJO3TWFWb9zyD2D3m/FUq2bwXei0t
	kZ3aUHzrcDPgr1P3JaM69ZNqF5YlNGch5VEf8kmEPzVj4gp4GxwdY6kJWH7auv3P2cOBHeD92Y1
	gv5i1NX6hJ5hqce00KNmvfkjbYXUOAzA5v2k16TUPRXFGv5DztNt4WjD7jADotbtUAUbKEk6xMq
	vl5HRTaZxUe65Jv/GShkL4k9MGq0XV/hGicg8DGu5xi80hG08C1pwjYDovcPV0nlPqc2PfISHwh
	EI7y4pqYFt35/o5D3+TsKQKSM3rTTH5DC3hzATbfNSfxHgIoGyHC5sXUIUgVUAPEB+rmHWCzKMn
	4hzEP0uh02Lkj1KRKGuCxfYVAKKFjPHyXS7StGJoaRrcoOJJD6jh1MmGBH9i7B6xx9KfdfCFv+G
	ar8UpaC0eB/yb6GaVxsA+fHtQpVB4XjeyiFSvDh9IvloyAUO+yC+rlk=
X-Received: by 2002:a05:6512:12cd:b0:5c1:445e:280a with SMTP id 2adb3069b0e04-5c3861669a0mr3006487e87.14.1796709228442;
        Mon, 07 Dec 2026 21:53:48 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c391b01c3dsm2304881e87.36.2026.12.07.21.53.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 21:53:48 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Brian Masney <masneyb@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org
Subject: Re: [PATCH v6 3/6] clk: Add Cortina Systems CS7542 clocks
Date: Tue, 08 Dec 2026 08:53:35 +0300
In-Reply-To:
 <179669055753.4.13751204587311899583.cs7542-clock-review@gmail.com>
References: <20261129-cs7542-syscon-v6-0-553dc4c01460@gmail.com>
 <20261129-cs7542-syscon-v6-3-553dc4c01460@gmail.com>
 <179668337328.43109.6911296838204536087.b4-review@b4>
 <179669055753.4.13751204587311899583.cs7542-clock-review@gmail.com>
Message-ID:
 <179670921536.5.7727062866260949945.cs7542-clock-hardware@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Brian,

I tried the split provider on the Almond+ with Linux 7.4-rc5. The
Cortex-A9 global timer came up with the early APB clock, and the
clock-controller child bound later and registered all three PCIe gates
using the MMIO enable operations. Both Wi-Fi endpoints and the xHCI
controller enumerated. A direct read of the USB disk raised the xHCI
MSI counter from 195 to 202.

The shipping Almond+ U-Boot reads GLOBAL_STRAP[3:1] at 0xf000000c and
indexes seven CPU/APB/AXI rate triplets, as does the vendor kernel.
The board reports strap mode 5 (750/150/150 MHz). The global timer
counted 299,942,167 ticks over two RTC seconds, consistent with the
150 MHz APB rate. This did not measure the AXI rate independently.
The registers confirm that bits 10, 12 and 14 enable the three PCIe
clocks. The 24 MHz SerDes PHY reference is separate. I have not found
which inputs feed those gates or the PLL/divider topology behind the
strap-selected rates.

Would you prefer a first revision that exposes only the verified
strap-selected outputs, with the three CCF gates deferred until their
parents are known? The PCIe series currently consumes those gate IDs.
If a gate-only representation is acceptable in the interim, I can
keep that dependency in the combined series without assigning a
speculative parent.

Thanks,
Fil
