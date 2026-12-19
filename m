Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797672596;
	b=ybXnskKDFLtsOjAnLLQOhYNGS370c/uRmgO9D6z6CEJfOE+bBEvsynL3oyhLf/btZkMj
	 AzBwb/AM8IAXzrocpmFt0Qi3etoV8kRwob23UfO3Uq1uXv/4G0oKpj8Q3sJUkyE6jLLRc
	 zxgyzCqkwiuGL36E1jocd4/BFwtN24VM/PXo0Bu/pyMGP+WTsUBoB4ceDIpyTKBNWXlY1
	 V0ATKpdS5NGpx5X4Tedh63hHkXQFmsqLaK3wVyZMNnFQ1QZ8Cifu4eRBP8IZz3vxvWh4d
	 E82Fi9gmAPoIxpr3crzTLksTk4MEWfKWHfXiwHUPO9H8NCf9IWx7Sg/oDLwrVtMsz9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797672596;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=bhHv8qz7uJroSLSnuYLOtPF5SBHU8aUTLguBfj1qQvE=;
	b=jMOt5NvxH4Mv3L6GASD8IKAP3y8RvsSXOqQwu0FApZ80Nj+y3/eL3DfSr3UI31VNKZVp
	 jre4M1kuV8gPXiwzOYMmq0D3n/x2Z7j4j74J8H11Uzkuq4A9n92CMRhO3PvAvL5hnSH+m
	 1JiUIBqO46F8kjLwVVg5FdUMy3VgZxPfUOb1yZ8ZKXqjLsP3Cv7bPtLtyIp5OJ0MxMu0c
	 z3VioAmeas5Se3O2pwU9cUdy/sEvpQpc1KVy0296afMimFYOQwvO+dciYy3v1+5fcltbq
	 NaNxItjU3sj2By556Wqy5gcL5L6iCNdspgv3+++ytM3Vd3X8LENG2CRI2vFw7u1SoCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D199606A32F
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 09:29:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D199606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so23721405e9.2
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 01:29:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797672595; x=1798277395;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bhHv8qz7uJroSLSnuYLOtPF5SBHU8aUTLguBfj1qQvE=;
        b=oAXjSE610NuBmU+foMQccCTD1TQQ4szM6kGjjeGCbr3xs5JnZN7KNAxPnPVGS/nmUl
         +Ucr7YLD/H1wYhCm9StLFU+yYp48mOIHcLFmG4NUt+JKuWF4JXf2CLXPd2OLfG/UtJ4d
         T0XNHl5LiPB73pTxEFMj0Ixa44oqBP9xnJAzhf4hpPj5Kg9gZQbG/OLQyPXR6xfGNLZN
         zjBkxg40kJWAw6ZDNN/WTE7uxhYTlGqI7qpsoXgOMO20d+e7NWi3zFJz0AVGAj1IMf5r
         AtcnkKhXxA6Ohi6IuHcfP8hSyNXgj3xp0ivdUa2ryM7YnzzgKKPXEshqfpMRL8UrCn5l
         a9Jg==
X-Forwarded-Encrypted: i=1; AL+hErFTnSBVftvAY5RopP72T9Fc2YhYQvu1yxHH+wHqKQTt/AkS09ogvZ07x4LgXhN6PnZMPu+5q6DHKGs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHersj4RpD+PWPQw4pBntR/Khx8KEo/W242HbzRYzypRbwMpxHH
	JJy/UE5fbxvAyX15+epUlYeEGcfUuZENTo6+JwhJame5kTPoITceUGsw
X-Gm-Gg: AZFdTZcKtGuVYFl0LP3fFJPnyOeVWJOsfU/fj46WItGrOOcdZB+30LBL8SaalUVuyqU
	lQIzgBb1tPqUpI84RYMsVplhBdMUNGjcRCzQbJU6/z0e1lVhJe7KpMYfeSgXMR3dXa0qYAwuBKS
	v3EOnD9Ub7iIIMbXpK/oqjlX9ykHwE4f2F5TAE1mVbNBriNae96d1EGtWrmHsxmcPoC1t5bSGJ7
	IF6Y0+SQZccnW0eqnmj88AOvUXTt9qB0EPcvF1DuDw09VFQxxbfPGMd3qk7+TQpQBihXWuPSQSe
	oRA31iclaCgHgHalu+DczU3SKoLonNU/HATOSeDsndwIrfAXnCWB6zMKd3ogAE5/4njG83KOXf6
	N7TzlKf7gX43h2a+SyyROZnPuYdCPikvPHDDPGchm2gLk7wauyz/wKCmdhmFL+3sOlh7CbMvoxb
	GWfSSan7P7k/2QUaLEAoIJbhSJk4hvc+FsBfs2ADCtoUX2EtKAUDFuaZDrEiXxKGczMvfCSzOvX
	dzkNoEqz4DQPTDtG0WeMbw9Azu344sMwYHecJ2KZZ2Si6zOG4c7jLv5EELiE0zMtXZH9ROdzmuR
	lWXhafHRQK7MolavmfniB0JwXGIKk2PagG3DsVkHKWzbDPmHUfqPdFJEzxVvqOhPAxniq8gtpFy
	d20fwVdT+3wh+B8Bi+9xPEhHsMsJHnHYSAq1fVCO1sq8k5w==
X-Received: by 2002:a05:600c:c173:b0:4bd:7f34:689d with SMTP id 5b1f17b1804b1-4bdb28ce614mr13374545e9.25.1797672594582;
        Sat, 19 Dec 2026 01:29:54 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46fbcbdsm48135655e9.4.2026.12.19.01.29.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 01:29:53 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Ronald Claveau <linux-kernel-dev@aliel.fr>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Kevin Hilman <khilman@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jian Hu <jian.hu@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFT v3 01/11] clk: meson: g12a: fix hdmi_pll_dco fractional width
Date: Sat, 19 Dec 2026 09:29:50 +0000
Message-ID: <20261219092950.916116-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217-aml_pll_clock-v3-1-a4a73d5a8d9a@aliel.fr>
References: <20261217-aml_pll_clock-v3-0-a4a73d5a8d9a@aliel.fr> <20261217-aml_pll_clock-v3-1-a4a73d5a8d9a@aliel.fr>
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

Hi Ronald,

On 17/12/26 19:23, Ronald Claveau wrote:
> Fix the fractional parameter width of g12a_hdmi_pll_dco to 17 bits.

Tested on a Khadas VIM3 (G12B), HDMI at 1920x1080@60 (pixel clock
154.190 MHz).

Without this patch (Armbian 6.18.65 kernel), clk_summary shows
hdmi_pll_dco at 3095599732 Hz and cts_encp at 154779987 Hz, but the
clock measurer reads encp at 154.19 MHz. With this patch, clk_summary
shows hdmi_pll_dco at 3083799866 Hz and cts_encp at 154189994 Hz,
which matches the mode and the measurer.

Tested-by: Lucas Tanure <tanure@linux.com>

Thanks,
Lucas
