Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685015;
	b=K8ugkywU8YYVWZgjnCqHDX28iRr+nnFPaJtJ8d02/G8w32Bz1sI268w4qSWuZsoW8Lpp
	 L83Lz1jps1383RI5TSoikQTxa9KGbyHawS4FIrOX0g8EBWZ4PDPlv7Fy+c89g2ZwpP41G
	 0DwOyBd8cCwL3c1ojLPu2lfRszsiCHmQuzl995Hi6NbNVkAmHfEmLFt0Er3wf150fkGTy
	 +4xCIBrc9kVE/Siwff3YGhVApFRGimSThrQERc4+Dt4I06e4G7oh/spr4s4yfDTH5TLRg
	 Vmiu8lqDNWJv0qpkMM2CQG9kIjREHCp61XDdSI+TXbeUjkwxjHL8+wkWUpZ4jr/iprw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685015;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=n/tY2u6+tfEa1mp72NekDl1Horx1kzuyFsI1HQndrmw=;
	b=Btbz83vYLpgcdwZm1lZH4aCj1zhIjN9tRhp9/q/lPHRZkmUrTmNBJ5gSaOoSf2P4RuCH
	 EPKbV816TlJhQkpM5OwTDJ6VQ9QW5tPK6LFA4xQX4cldEHPjfIYoPREb+ya/pTJ2B1zMd
	 G8b0j31ttGZI6xIHi95a1k9Mg+EMMFZqHSY7xK/ZA85QT4ThNQ/j1tmkQEBqJiWP9JCkG
	 So8PH9ZC1TPA7r3FH/o56YUnGyf3evY/8fINnq2zsbPhMx0CcJEfIKl0C0l2AMNxTGPgf
	 OC3fRoIZGlBmqsadOBx9aGmMPZuTYSMsrEpsmE4s+xSVXGDPkNkxjRPZEGZhDgljz+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=illinois.edu;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.231.201
Received: from mail-oi2-f9.google.com (mail-oi2-f9.google.com [74.125.231.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7865606A334
	for <linux-clk@vger.kernel.org>; Mon,  7 Dec 2026 23:10:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7865606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=illinois.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-oi2-f9.google.com with SMTP id 5614622812f47-57eeabd3c74so488161b6e.1
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 15:10:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796685014; x=1797289814;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n/tY2u6+tfEa1mp72NekDl1Horx1kzuyFsI1HQndrmw=;
        b=GfjCyk77lo4LMIC0g2ii41vZgnH/9Z4QuZvdLHqkbmYXmJdkGP9u1/EQZdjMBVn2Q6
         9josWO2Wqmbo4gE64aMReztCQEIP+wPHdctHFQcgXCvZYaYtufUu2Ikv19s8m8wLn678
         S3WN0/XvwBbK/wwJCvBB1hkTzese2mFmFmMjxPa2cwsxBquG8epi3LHsOyWrq4nrAhF/
         pNx1KadnvpzdjorIkoc1HV47dMohxi7KC47ZOQA6g6L/hwR8rNawaIxZBsIGDqD6WdOG
         aCV26E7Hvm8wEhwUtR6Hs27rMqSr31W1fM/I2HUSY5m3nPhGobL+g2RT6DzNplf2jXFP
         nVMw==
X-Forwarded-Encrypted: i=1; AL+hErE1tMdHTUP6VGbGP3iA0J+lHubbv5xgiIC26w/UdTTtS9oxD57VOtoYuHJkMFUGbo7JOwxfI/YcL6U=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUpH0GJ9eGt42FOmJRV1/zKFkP8k+w7JTr1mx5HeYXHr646HiW
	CzKfk9e75JF5KMMDW/MyZpxYyxq3qObg2jXOgkzSrvBDXINg1Tf/PA76
X-Gm-Gg: AZFdTZcjCjZgSaU4yI5O9mzoYauQyDIXSZbYcaHKJ9cDlgsp0tfuslqIIHl9rFbPwVU
	Gld01kOewec4RgafGLeWNjbkUSO4vd7LBScfmtkiL0k5oEQJ72nDNoFPPymTUih4hA/kYc9Qtyv
	X+4BFrXUp9TG1p6yl2PLd9Xe6LwxW0BsTjXLeDpasC2Cag698KKaefUHSNa7mIvDVJscQhzlKl8
	NXXixiACqLWkUSqDk22Ghy/nkqOzrtMumNQy958wr7TqN1umPaOjXXtvkao4Aa5PrSa+dz7Om49
	I1utDFn/6ynu4bM5ul3/U9kObbzp4F1EyZ8m/9s3whuWX9mHEz9Bcg9lGLG4yqPSUMp62wLEu1Q
	Yk4BjH8xt6oZViZrW3ALQ7xYfdm1GBGlXxEfH645PzLlsObC22DAZa44lFbpCW45SyR8D7a1/2E
	K8SCtPoPD9s+/U+v1Mx8VBADPxc3QdlEaa40+ejBVqGtTSIbEiiDo92fL4lwxGT9M/kLKN3iqv3
	BlOL1VUWQKKnHvf2iCUUlw5a6QEq7gvClgLcy2w6xdkMTvFQSIPvpZLpRSa8TxqxfNd/gtLRN6t
	lXcspgz5w1bkff+auau6q+MgzgzSAv+e66Vij85CMU8NEhE=
X-Received: by 2002:a05:6870:d97:b0:4a7:2baa:8701 with SMTP id 586e51a60fabf-4f1e5050eb4mr969580fac.15.1796685013854;
        Mon, 07 Dec 2026 15:10:13 -0800 (PST)
Received: from ise-boba ([2620:0:e00:550a:eb33:cf13:bb60:3a33])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3bfdb1747sm8988738fac.7.2026.12.07.15.10.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:10:13 -0800 (PST)
From: Weidong Wang <weidongw@illinois.edu>
To: Brian Masney <masneyb@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] clk: vt8500: Return the error from vtwm_pll_determine_rate()
Date: Mon,  7 Dec 2026 17:10:12 -0600
Message-ID: <20261207231012.479924-1-weidongw@illinois.edu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179666745775.22468.11050552498283988273.b4-review@b4>
References: <179666745775.22468.11050552498283988273.b4-review@b4>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Dec 07, 2026 at 01:17:37PM -0500, Brian Masney wrote:
> I agree with Sashiko that the commit message needs to be updated here.
> Otherwise the fix itself is correct.

Thanks, Brian. v2 with the corrected commit message:
https://lore.kernel.org/all/20261207-kbug-l1923-v2-1-a657839e5e7a@illinois.edu/

Weidong
