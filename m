Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124388;
	b=AwXXsM3vyhZPN7VA+Ikw2EudEsB0ZDR2VCgwXWHjr9X8i2RXHObMYakHgSjsqLTTIO6V
	 2c8c2KzWh3Vk34tzKsZRb1nmdplX8qLqq0Raz0QDpN3lrv1R4fpv344TeYumtPKvHUaHq
	 pB6+7Xd9mLlIvXcFtco1PkSh2KNZa9ZK8slvzQU/HGlQMVFY6O3+K2Ok3qZRgduHs9eXg
	 QsR9wqoh1b82QJ7mUGUTqxOGP2J3CzfGXtqm9+lbasOd88aNUDDwB40AtTRlOhWP5+S5G
	 ogbnHEvuaDLlxq8D7d981BxeAv/LxKp78+VeSEyLhJAMfvSjP5Ae62PKJbmjVKil0FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=XmINFcmbWw5Ki+5zwrwXg8M7RnbNqtZiZNzO+n3Tdlg=;
	b=twqsFw71r5+QJooCF9Jq4Psvjhbcsi9ZOAXPPs6hb1DBNwW1bq1QyTfVI5qLgEwoIfS1
	 UEnPTRu2utjsyayiaOhUXWrRa6zL8WmcW0jxZzAembrZvq4aUV/peXfidu1XtBZa/EddZ
	 uZKZOeWcmEdfzFfpEnkCBmGYQAP6DP3qldQLE4k35vkdRKHojNN5fkbHbuP5v91Yh7KH3
	 TasCvlu5QsgC9OSp0WwCmo9HTc9N4EOTKYGOnieKNUGLp8Qteqct/lcyfOD681wWmso62
	 rlxYxkoA/oRmoT/Hcyqq8+L/mVJ77JTtZKzxbjU4CS6Ch0Fzy9042ZoJe/uLTXvNJVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lEWMP7nx;
	arc=none smtp.remote-ip=74.125.229.137
Received: from mail-dl2-f9.google.com (mail-dl2-f9.google.com [74.125.229.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82F96606A684
	for <linux-clk@vger.kernel.org>; Tue,  1 Dec 2026 11:26:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82F96606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lEWMP7nx
Received: by mail-dl2-f9.google.com with SMTP id a92af1059eb24-19305bcb6d5so1668211c88.0
        for <linux-clk@vger.kernel.org>; Tue, 01 Dec 2026 03:26:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796124388; x=1796729188; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XmINFcmbWw5Ki+5zwrwXg8M7RnbNqtZiZNzO+n3Tdlg=;
        b=lEWMP7nxfqMqdfRUPTNquDs8qk8Ah8M53p4opL1jqjykQb20zwtKDrnsQcmbcvoiyx
         Ka9w64OKv4uYrEsiZb4RChuIUWXchDHP45uN1xsErvO06SR2iS1zG7AMTKcsxaWUw4ZQ
         VkAcWy0ifH6xnucCj7ibiaBoZpJpkewcFyK7sTw7P6luKuyqDaxE994sI7aFEMQP9Q0x
         6fSzX+v2scxrYdimJrDbetKTFG2ldRvQI9FRFQgscT/3vvx5a8xuwoZ7/PCLCjrnsbG8
         5bQnRQgS/IQv3/EiCauQD6kWAXxNsOawsb4IWqP9BQHeXxXU0l6hLgOryQvcjpRaglH/
         KlVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124388; x=1796729188;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XmINFcmbWw5Ki+5zwrwXg8M7RnbNqtZiZNzO+n3Tdlg=;
        b=J2fwxWer0yta63EoXOYcB1cI8nvHcC61dO4DkGrPK2nlvki/m9X4knDLhZ41pxjWO/
         YKlFz7Ibk4wwJTO9wogyr6iK8Nq86spKaoqOODiFWM2SZfjfRoO15pR5tHmjlMmWGPIY
         BoG+qhDhBoGLDqO20UDgEU7iVaHY0jWKh1CLB60qaINXopeP+QsQ6SvgFUOyNWNYHY1O
         /njnlPh0gaXAypOcc3HbSpDyS4tGcyvxgbTnYRuS0ZJjH0f5XzB5HtbBRo87WBb6PsW6
         lgh1dwOFMObPXIrcd3MT5Z5LlH0PIbTkjKhDUEbLfwXGOUG7ltqgjlI76ATZ539eOT0Q
         R+3g==
X-Forwarded-Encrypted: i=1; AL+hErGx8rGZJIw+WSEvw19l4a3UoPNIp1SJXFMUDkajk7jhkULcvjDefvP2Mu6slh8XsHIqh8tA5zLYRl4=@vger.kernel.org
X-Gm-Message-State: APuU4Z95CR7YWd34oW28CcasAyTUBTrqs/anmEoHMH0r2pmkHQSLtJ2j
	S/sKm2BT9z0/0sDL20kNb+hiCNLwZ2Vdk07n+l6hybL20Fu68fhtsnf+
X-Gm-Gg: AZFdTZfdE+KrlXUnE9BTU25UaK7XHwB9FrtHuR3OYyft1S02oRoqbAqzNu8536VJRG/
	NRvvlGkbSbRfTTgdjt/AdBFzCYXtBqEgNCCTVSvy0D5W1smGYoR1OSZBzfdmxMBdT1j/V3Yh+/L
	G0QtO3WS6+ojLvIUjfEdCLZZrcmFd9rOaRIqdxS7YeayOL+e1cby39aSgvtnWazlkvknbG/hyYz
	tb6UEoJkhGzQk+QMZW76WBsPpHFODn7GPh0ihW8vXC+ao55ShF4L5UrCvs2ye0gg6i2CoYgIsiV
	Dqfd/Ut6lDV46TW4aFCWyg5IxvBuawSxGmu6vAJ6VbjtGkMuLfCe6KEg/bu95QL3dfU0rCm9Ust
	LE3GxleuR9h6vd4CdG/WgW9C6znYb7G9xR5NmAjo0/wvRzL7Sd0b5zQsFnNYjx1YfjspvPN/irW
	wfTnjZ9rq2OoPIdI+Vfb0W9wYym6iLZ/d0WhnKn2EWv1eUvavgzhYHFH18DcnbUoo7T09MyA7oA
	++SU2ruRfpgQIRjTUOHTgvNco29wm8oHxO2lH+d7fnqiprJf9VepBAFzbJtzRXKCWdRSLOzIGdQ
	K1M+d6DOyX9TK7+UZ56rOSUnH4QArflJNykkDYde
X-Received: by 2002:a05:7022:7e8c:b0:14d:c53a:f6a0 with SMTP id a92af1059eb24-1b55689eb35mr37611278c88.13.1796124387462;
        Tue, 01 Dec 2026 03:26:27 -0800 (PST)
Received: from localhost ([2403:2c80:17:1e::206d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm131563263c88.14.2026.12.01.03.26.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:26:27 -0800 (PST)
Date: Tue, 01 Dec 2026 19:26:24 +0800
Message-ID: <34e2e32da21148891df762ab186d1042.codykang.hk@gmail.com>
From: Cody Kang <codykang.hk@gmail.com>
To: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>,
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Haylen Chu <heylenay@4d2.org>,
 Michael Turquette <mturquette@baylibre.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>, Philipp Zabel <p.zabel@pengutronix.de>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Yao Zi <me@ziyao.cc>,
 Uwe =?utf-8?q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 Guodong Xu <docular.xu@gmail.com>, Icenowy Zheng <uwu@icenowy.me>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Sarah Emery <sarah.emery@canonical.com>, Ze Huang <ze.huang@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Cody Kang <codykang@vsit.ai>, James Morris <jmorris@namei.org>,
 dri-devel@lists.freedesktop.org, linux-riscv@lists.infradead.org,
 devicetree@vger.kernel.org, spacemit@lists.linux.dev,
 linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org,
 linux-clk@vger.kernel.org
Subject: Re: [PATCH v4 00/16] drm/spacemit: add SpacemiT K3 display support
In-Reply-To: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi all,

On Sun, 29 Nov 2026 20:32:12 +0800, Cody Kang via B4 Relay wrote:
[...]
> Their Tested-by tags were given on v3. Because v4 changes this much, I
> have not carried them over: no patch of v4 has a Tested-by. A retest of
> v4 would be very welcome.

For those who want to test, v4 is available as a git branch:

  https://github.com/OpenHOX/linux/tree/k3-display-v4-test

The branch is drm-misc-next (5ce32a0c94a8) plus:

- the 16 patches of this series, as posted
- the clock patch that Jerome Brunet applied to clk-spacemit (patch 6
  of v3), which the display needs at run time
- three commits that enable the eDP panel of the Pico-ITX, which is
  not inclded in this series.

The test cases I run on the Pico-ITX and the CoM260-IFX, with example
commands and what to expect from each, are here:

  https://gist.github.com/codykang-dev/8289822363ed977d18aa4e7cc1e6f5c3

Cody
