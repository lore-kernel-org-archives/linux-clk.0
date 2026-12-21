Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875411;
	b=RfOizUQ05mG9UDsyVBGBfeJez3v7gXSfGznsCkqSxJoWnTVaHW+hJt8M312zGY2f1d+d
	 J1Y+n7hcO4fRIwILqcLWx9Fxov3SwXVuIu0d4smwjk6EJh5ji7RKdY/XWHeadrmlMnSCA
	 D8VGrg8X+QLAOvTXcsAV3sElDu/x/qDkj7jNSYRCsPf+pZIoV25/eUFNM3PecmqfDNGGW
	 VduVvdZeoDiCTnf/L1BVCZY/F/px2Jsj8pxaACTwkJ1etdqKua6Fws2w49K+qvnu9XJIq
	 fuet0M/Hk8INS3ZLNtIhC1TBDU2Yuu55layC11f+focCbwWPZG4A6ZVSoCSsDBKnasw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875411;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=/uK+6a8ruuEC5i1l2ebV4iMMfYnYd9mFS4OhW59vhzU=;
	b=zM7f4GHiVGubpgyTafPjrmMMIVs6Ypp4r1r19pbkbNvjNQNpHwtftpFg+kK7HhOWT2xM
	 gLL9Y9Dux7bKmaniVzARE1KWCRK1dRt6Mhb1hfxVQAjAI9+JpJVfTcEMSfIVM3hWg4nKT
	 asUZXsEAZTn7qqUJensc073Weq0pvaQmWtj1pa9yiR5sAfDMppxNVa7WKoYKxXS62CLrF
	 /wcBbqYAp32hmUN48lhl2VcwiXi47zVG2NU7vlJOkyOLMJk5F2dN06B2kkGLLm861E2Ms
	 gSnG2Px1gN4VZIydAwFA1hhi9Hl562TrErj66tvXkRCLbs/tki0jgUAKuyzvx5zkeFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E03C608EBFB
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 17:50:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E03C608EBFB
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd999df950so121385e9.3
        for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 09:50:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797875410; x=1798480210;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/uK+6a8ruuEC5i1l2ebV4iMMfYnYd9mFS4OhW59vhzU=;
        b=agK+s/IJ9gS8HNBDkN2v/pGwFqBJfKkdLPqOu5FRQm0ZvwQkjSES+PQQWTtPiLhG4U
         klCBxM5q/5e3YspDRDaTu10LDpftfnI51cpr0rowJlYlVH4ZwzQYzE8X+d9ZEyoUwmz9
         ozp8jEgdrsVmf0d4DeIANC+lngCoasFXYADUZuduAoWY/LaKJ3n7bveWcqtkOpbJi8Ut
         F+rW6hMeMQbT9pMzO0EylGzxngszOHWypkcXp48liI3rNQT07hsXNaNtEFFtnOPUAWem
         OlxeTJYUn/x439u2wXa5n2sDLCAVsI4dC3cC/2fuFXbpl7p5pBjTI29lzh/wd3vXVWZU
         kfxw==
X-Forwarded-Encrypted: i=1; AL+hErGYSFFgjwx9RmRUe6dIKA+CpPGgdEFD4DNWP3POdAsabyICEvQzX6EQ8RG+gBilDg5Us+AjOIOaafE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlpAJkyGiVgeodmSoW3ceqEzUw5Gy8JIY8UwMByeE3ePR7Ut9T
	a2I7BwUGq4XkihLEJ1mpqw3SEgU30jdETkK5KHP97+WCV/rhbmH+5RFe
X-Gm-Gg: AZFdTZd95Z4h79uWM/ESIkZ0DZgkhD0KBVndf8tGsNctb1lI3wjSqBWdgODFpYW37IE
	BkLPXLWnUH3k3veu/6u4AcjHsfWBWppsW/Keh3WlVtVZViN7oZzLSZvd8/2ESNHn25E8ZRSvHA1
	Ttmv1t1w0+lhNANXGfPzb6q0O7C13oOoM6iUfjU7xoHqIGqR3oIyJdmOK/Nsat0v/PC5bDpRRQp
	BX9aYVhvyuWt0MPySCkckf6WREzgAz8uZ3DR8c2hwbl06DK7ISN175115mPsrIJgjuQcOqIfxV+
	TIs68ahOlIa5o/20e1HJLsoOoibeRDXqWcZCRGPsQqmw1RsgxZzIk9RSUZZpUaNd+daPpla31zW
	ftnyPV1BbPE8yiyGyG0pjRsOhyix9Q2gCk3/+dyDE3GI3P3UFDbeBorCmAS7zRxgWnVNxB9FeaT
	U8fYwHPkfw65oRNDEvzxIC9NamTjMO1nN608AxOvpEbSW75Y4MJmTgfHNpZ5cawglxkNgY93uKV
	dbl3MKkToc+x8GhPtFfO8gwmAVZ8dOlHo8BdUjX9Jf84NtNI/ePjWw+L/YE3J0UUz82JvkCyXdr
	wh+vDhFMydz51RjxGKuNWFu/JBWA+QWJ14FfCM5hCrVrlDHD+8p7L78UIBN5cv/0IDoiopWUXGH
	+2t2WZNFgNke9zGvLZs3KbKCbLEvx9SfJ30y2h0XBnFZd4A==
X-Received: by 2002:a05:600d:82d1:b0:4bd:8aea:160d with SMTP id 5b1f17b1804b1-4bdb24ece4cmr139962265e9.4.1797875409759;
        Mon, 21 Dec 2026 09:50:09 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm72973945e9.13.2026.12.21.09.50.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:50:09 -0800 (PST)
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
Date: Mon, 21 Dec 2026 17:50:07 +0000
Message-ID: <20261221175007.478937-1-tanure@linux.com>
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
