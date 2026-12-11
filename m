Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023395;
	b=IpJAmPg0Dnz2nDj6jjIoBFbsev6XMT921Z6Mk8nyo3Se8ow7y1wEuCnaOjwfpiLQM+E3
	 5Wtsbov7s4CRtAb0mXKt5/0UpkzoxKUQd9bJvJw9rNC+Nqh3l7/BmRvf39byszStaos4w
	 vYvPwturOBzXolGjQKpxgU9jYgFlEUU29ho4AGCZ+nnOz03q8BlfeILSIO8tPrzBy19qt
	 W1H9sLtIY49YSZESr6rHrSmvj7SIQjRVt/PKpB7vfaFLMY9ZsgGrs0Sv6EuD70Ul7KE5A
	 CqV7wTCWdph+S4QVBt0GicMNLd+nEP155sQfbyUX50jIG/D92WilSbeDr5jXNKSEJ8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mucQeKV4FRCRf8S8xdIwK3CHpsqjlq+M1Ac4D7m4qnE=;
	b=MBY3tZ/Bg4dlnj4GCBqhSWUylvt/7cZhmBmd7qhMz7PUxAcduoge4U8wsR8FONkeAfDP
	 EP5OYJvW+fUi6cqBB43rwEaqYhXpMJjU0svQs2CVRaRYcx78L0QhGYE0V3Gi/wpDEK+uR
	 hDcr4nTOb5vDxYHib9riZ9LVp55DSLkijkTHsY9aiZRywGJY1h7uuZRrSVUJVwUfO8BlF
	 nCg88ETa7luivJv4eQlVlcrVN+i2in84WzdKIXxRgx+Jj8ZSNkwtEMrCbKukeNs4m85Q0
	 ZYVX0MfsTDpROuPoF10PFMP91ZKWYldI/SgnVKMf7TwR8sfK0Nf5wWHiQJYRryJ5dSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FEpaXDpP;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE041606A325
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 21:09:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE041606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FEpaXDpP
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc1ec9e134so8259855e9.3
        for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 13:09:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797023393; x=1797628193; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mucQeKV4FRCRf8S8xdIwK3CHpsqjlq+M1Ac4D7m4qnE=;
        b=FEpaXDpPGrp6ENZnS2yRGzAt9VmoFXL9zqZmFv++CCA2uepALlpUwqD1DcJ5uEk0WZ
         CefMC3ZoM6tzIndj9MFCOnnBdgMEggK1C/ului5cYJZDqDnQ9W/0mPN3vh++3OSPi+eh
         f+uWrkNdo1sY8wUrkW2KfgLUUMrRMlN6IqP7lEFfLBKtGY68Tsz+7Lg04SB/zNBX2diZ
         IBNhSZM0XnJlDqZFeBlhSPiY47W1RWkdWnQOO8guC6KH96spjZSJdNO8A9Vvu1yce8N1
         g/0VxyNe7tvUqehB2G4w90SGqdvcDmuchn748iFOS6mMU2TLIhvv5rQN0xZBRbHIQhV0
         SnPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797023393; x=1797628193;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mucQeKV4FRCRf8S8xdIwK3CHpsqjlq+M1Ac4D7m4qnE=;
        b=hIIb5eqevNx2/cbRSzdk9NODAVKFRatH7u6uJLL0bypgFozJPB4tcPyEgLuNd0xxjV
         AcKsUUG1Og/9Sh08yBrvhMYOoNVm0lCcajHAJRMOSPDi1E2tJd2te/kxkDvekwO1ATXX
         3mjG2bL6ZqU1tOwB2T3AMPwCxSZi4L/R1ecq2wowZJHtUCrXYDrfvC4ZDF5dJcwd9H/l
         tDki0wjZi246yOx0IoADDzpwkWVCtCAQVZgE8yN/AzXC6i+j30WLnrq/xyemrlIJoUa0
         2M4DifRe1wuh3iYIL9C9CcqZlXGPvwiVn+Qve2m3tCVMdz3FsQyyseqqc0avYVIiNniP
         jE4g==
X-Forwarded-Encrypted: i=1; AL+hErEei3EaTZFbDAazTpNvAANfFc4GKw9pE8W2dI33SSi9Tr8uIxdlvNz+OkPCpJdb4UzjmajHrN8iEcE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9IzNkYEbfHDgDfPiqbp+nLRT+tkUgLFSrnSxpNJbeI13vgm2mz
	kCg2cBYZUnm4h6fREl1VFvBD+QZrypu3ALXZZ9NvDXgcvgbBqXdvX+MO
X-Gm-Gg: AZFdTZfIDmsEgong6Qaj7nx9vm1moN9VyvQLp2sgNcwZjmPWXPTtGmQNbr8nVka63GS
	EalAlFpcYcWpWyw6J5qcXFOBqEynuqSb5ncrZXNI9jFTVNOTXqtqVNR2nTHs7iEqg2ajbh8giir
	r2xoyb6Iq/tgpFbiJxm9cZWpJXUO5KvYFhHFIiXRTE5yArOxfZGEuGnWPDI0hDO+FC0sDxKOYC5
	cuU6dF+WlGPSb6QquAhJ9VQUdFfvlYQW0QvNKmaZi6ydXUcVCa2OoYDslE8m/vro4KkekpvWFhR
	N5Q+DrlP3Gc/vsuYG9zzwHNOYUfERD1JwDuzzWKmboUnGeE+HmsIy/NpjJanTpn9OsAoDqGaFGw
	UYO1v9yTn+ip5d//UW70wsEe60lsQrc1+3PjuYbY7KBI30Opfm4yN7Mm7nzUKc5VFzKfqmquwny
	FFe826ueIABFQaoH7lAdG9/jQfPqWB+jHqH5D+2zV01pqPq6VJeInGthooeQQNlHd8BsjGQflnC
	hyJuLJ/FlUe5noL7UI1eRFr7KRISkVYrbDerDkvYWtv2GRvRb2j0q6LmzfTWzWCQeBb2G1BAlu3
	/5YH3QNa3i58XDs68Y8BiI5eO3To8meaxHGFVsmbX8rwNTEsoJc=
X-Received: by 2002:a05:600d:82e9:b0:4bc:2f60:29e4 with SMTP id 5b1f17b1804b1-4bc2f602b73mr49191265e9.34.1797023393079;
        Fri, 11 Dec 2026 13:09:53 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ab67bsm58700565e9.13.2026.12.11.13.09.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:09:52 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Daniel Palmer <daniel@thingy.jp>
Cc: Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/9] ARM: sigmastar: Fix DT warnings, enable in multi_v7_defconfig
Date: Fri, 11 Dec 2026 22:09:50 +0100
Message-ID: <20261211210950.2537003-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAFr9PX=bnNzVOozQofh2F2UyNAikQvizZxa=rbF088jyEY48nQ@mail.gmail.com>
References: <20261211135837.1216279-1-angelo.compagnucci@gmail.com> <CAFr9PX=bnNzVOozQofh2F2UyNAikQvizZxa=rbF088jyEY48nQ@mail.gmail.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Daniel,

On Fri, 11 Dec 2026 at 23:09, Daniel Palmer <daniel@thingy.jp> wrote:
> I'm not sure what parts of the SSD202D you are using but it's (I
> think) fully reverse engineered now including the DDR init so you
> don't need any blobs.
> Maybe we can work out the bits you need and split them out of the >700
> commit monster branch I have and send them first?

I would really like that. If you send the parts you have, I will
happily test them on the Purple Pi R1.

I really like the idea of running the mainline kernel on this board.

The board uses the UARTs, the SPI NAND, both Ethernet ports, USB host,
the SD card and the WiFi on the module (on USB). I have already posted
CLKGEN, pinctrl and the SPI flash controller, so please tell me if they
overlap with your parts.
