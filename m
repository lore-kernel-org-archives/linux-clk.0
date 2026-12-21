Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874649;
	b=Uw1cIinNYu+q3KzffvYIj5jdXAJq/3mcdQtgHXZpQ83TVBOCoSVz3vvuJfMYq8HOiN7Q
	 6rBF2Uez3NyHtwhSZI+Bs5NWckP5UoYUIoBtnf9NywUH+QG3CXhJSiAYbTUNyR7n7oqCE
	 lTqRxCewoPy3j6aFh0sPH9x5WPTJEhXtXfGFqiONNdTLe0ihMEWTC1BaAYR1IMAVlxopd
	 tjG3CrS2uWimilFIZSBfCbz9CXJp1vGdLjFjn3lNUGO2yLh5tTQWxr1Ro3+iPNl5Vr6yI
	 KyjTxpIFC1r/j921K5cDef2/MjtMIYK4OHZFIT7vcZUuRMiBX9+PsbvruxaoJ8lN2xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874649;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=/uK+6a8ruuEC5i1l2ebV4iMMfYnYd9mFS4OhW59vhzU=;
	b=hUlD39vGfk69DzWZ89Rw5xvZginUdhvzvinPEG9PMeBZlAk/2V7w0pOPzs6FSVWyk1BN
	 Y1hY6ngCAT3e56T4Q7IRFT5lQSfM9a1Fie9WaVe6JjRkNEkPj6+E4fl5GMaZ2nOLLz7lT
	 nVVTouIal63legbMJ4WjyHhECvF6epLRdQEZddFV1hNR4GKstt65y5D40ulxaVsEAmE+b
	 8rpBgx7vfqE8CpV4noZQTrk3thHNpekGKbvr+MU21aSEHSfpq81GY1f9/H/u647DmHbOS
	 BtcQ75RnMUOYlj5aaaZdBowWjnPMTU+uET4/HRkVoYtdE0OGnV0rfpFFqkeu3Hz9hgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65F656137B8A
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 17:37:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65F656137B8A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ee39ea767aso2273339f8f.1
        for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 09:37:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797874648; x=1798479448;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/uK+6a8ruuEC5i1l2ebV4iMMfYnYd9mFS4OhW59vhzU=;
        b=WChtpcdK4R2e2gOueIt+iEGQYPs7JVrcmu0VresA0YgVVXVc86sBVkIprrJwfXPdIU
         ySs3z0COV0+iCLBXDbdaRr+thHmjMHk2ifr0D1YT89loATsJ3RwJkB+LPf0foGVPD0fn
         UW5NsaJRAn1yIZRxJX79mupV82bcFZ6Z6v9if5EsYcBeZW4dS7w1D1z/sFnMk4U+Vh5O
         9MZ65leLTRHCGsfYpLTywZg6VMlTDUMbkFUg9U3OxjxOQJtDR8WELlfb+JnFGKi74Vts
         zA4TSgDPzZMX1K0U9n4EZ842dJKK7h+XoT95sj1z6KSiVuppk50vjszuq8WwnRoeFxsf
         KAZg==
X-Forwarded-Encrypted: i=1; AL+hErGQSrHeB4xOL3/r475gv157aMkYZzA7aB2QoYK7S/ULOXTpHKjD5uaBDeqwCytH3eRrBKOjlU11LUw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPLOCfJG4l02E7B8Y1yKizuTNAXPGaDa5Qc28EPrKvgsFZMx0R
	FgzH61umM4AaII+aQRpNtL6eQjHR/O93tNzSi9eei+nzbUqWbCPHI9Na
X-Gm-Gg: AZFdTZftMSiFhe1jJ594NB6EWBd/C2zsHRi7vTthdJs8wLAuv+Gb8RTd5vi5bysMCOI
	yUfEBt4H/Vd27s+mCo0LMP3oWtDOHKo7tgm37t2QEJzQLdoNLlj1zZ4l4ReCVIqxp5Qqa+BxXA8
	R0iY4HUTjjsIcpwoCj8KEAATZtcyDFSlzeBBcX0jxphtlRQ4R3teCbv+A1ZqRpl++WHwjSxW9cW
	u7wtk/v8KfuwhNX7RXcVB1g5hUp+rlsZupJrFPf1DirzHajHH5irI+bvtRjq7AGkojKdvgBg03m
	mwooxlsjC6QZ60DtOGRhyEYU0oLywxwba11JAsNvCrkzF4Pd5d3Vz29AXTal3pyjwE2mUiHMx2D
	hVUk+ireh0S+uCmyZz2FpaVnVDGB5QMhkLXpiQHSCnIMhxg4V9zIO5iIabswE6kjcjfENG2nwIJ
	ecnwEOlLgNVzR99HkKz8JCOEQ03XHjjH9jnExfTa2uVcYCgYF9jmI9HGN6eLJ7bhSYQmzk09A8E
	kY8YST+bQfZzmWkF8HTlIFbHtITb5BVhVcqVGKnH3/1I9x4u9yrzGqe8JWgVolRvalQMaqfFQ9c
	X0rVJ5TKbtRiOMT33agFTIm80DSaN1tqidcpBUCmnv3q2yxx8RyAyj6MU7KibHErBYAOM1YSwyh
	wycs4cPmIkXSLkZqs/VctDHClP8/zAvHhf8b/ZLouWVeOjYoZ8qEC7HFWEufJ+lC3X2k=
X-Received: by 2002:adf:e00d:0:20b0:4ef:f30b:7d8a with SMTP id ffacd0b85a97d-4eff30b7fd9mr2671025f8f.44.1797874647519;
        Mon, 21 Dec 2026 09:37:27 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eeddd15324sm18915545f8f.8.2026.12.21.09.37.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:37:26 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Vinod Koul <vkoul@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Jerome Brunet <jbrunet@baylibre.com>
Cc: Kevin Hilman <khilman@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 00/10] Add USB support for the Amlogic T7
Date: Mon, 21 Dec 2026 17:37:24 +0000
Message-ID: <20261221173724.340681-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266737@kernel.org>
References: <20261213112510.961141-1-tanure@linux.com> <sashiko-outbox-266737@kernel.org>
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

Hi all,

On 13/12/26 11:43, sashiko-bot@kernel.org wrote:
> Sashiko has finished reviewing this 10-patch series:

I checked the 8 comments on a Khadas VIM4, with v3 on next-20261215. I do
not plan a v4 for them.

Patches 4 and 5, the controller restarts before the USB 2 PHY on resume:
the order is as described, but it works on the board. In a suspend test
with pm_test=platform the USB power domain was switched off, and the
devices on the USB 2, USB 3 and USB-C ports came back. With runtime PM
the domain was switched off too, and the on-board USB 2 hub was found
again. I did not test system suspend with wakeup enabled.

Patch 10, CLKID_SYS_PCIE_PHY: I restarted usb0 with this gate off. The
USB 3 PHY init passes, and it returns an error if the PHY control
registers do not answer. The port state is the same as with the gate on.
No USB 3 device was connected in this test.

Patch 2, exit and timeout paths: the next init holds the PHY in reset and
sets the port registers again, so it does not depend on the old state.
Unbind and bind of usb0 works.

Patches 4 and 6, dr_mode: only the host role is supported, and the VIM4 is
the only board that enables these controllers. This can change when device
mode is added.

Patch 9, missing Fixes tag: this one is right. The commit is 140f074c3127
("clk: meson: t7: add support for the T7 SoC PLL clock"). I will add the
tag if there is a v4, or it can be added when the patch is applied.

Patch 9 is new in v3 and has no review yet. Jerome, could you take a look?

Thanks,
Lucas
