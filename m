Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974265;
	b=QfrX/KhYPEltpbcaT6NjlTBIQcdcOqzd0ceeywVtsTJ0FtWbmPTboLcxpdJEKCQjJiTu
	 oP94mVnQrh8uMC1DaU/aT/B+sB0DhuFXBX331E7Xv9qRE9qGnbcN+0MJF9JUdP+5w/wsk
	 jewepoc4sLwiedWx8K7c+Jx4viRUFKW3neQqVy8PTBud2GJVoJ6nQow7y/GLJk40M0lRE
	 f6szyzlB0UEPJeUGf16arI3fpQNLXsFAViR908rhggaHJVX/KTOtTGvYR5tI9x7uA0YQG
	 HfhBLF9X81R1CbFUhKTL63aCRKVsCiZ2pGD10MiUoC5FnCUBfT/0Pmng55RgxkaDRAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974265;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dNH/5U0kmoTepGyxyvvzwKkfDbitMCu6mut5vaQ4wkw=;
	b=GKoiXRNQBg3a6wxbEELI9n8M/FUAZyxWxKipsd9IIWlRnu6146vLWvYIOru5lKRUerYJ
	 JqftXYV3xRBLaErbqeYjJjBpomViFaNQ/zHU/qAoJ9Qm9qfBV+uQ754hj72o07OKN/WB2
	 9zjMqC5mHu1IvnkxpAY+f6woPsCT5HvfXG+9ovztehRjvgOpB0zoc0gmk0yvt8H0eKzef
	 1j/Nf+AX8KyRTgPisWbyTpCCtliyfj7Ca8hBvjzE7ogSsrdQJNxaYw5FEhKDo/jy89xN9
	 Q+uVAbYwA/CDG2ln0m1VD4rMnqvMjR3IxY2u4sopPZl+DQPNocGgGhPL4A9qOunfvyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35C78606A31A
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 07:31:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35C78606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55c5b6584ceso4621491cf.2
        for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 23:31:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974264; x=1797579064;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dNH/5U0kmoTepGyxyvvzwKkfDbitMCu6mut5vaQ4wkw=;
        b=bKX782VNycrgjwxizhjEPqvhNV8h8hcSaUh1I9OzHW0ir7vmTFJS0LZ+N/QBNQYowh
         v/gIFyZxcwXeXixh0OGcsQzgL6T75G1rj92yvVqVlb+PW73OZxaWIYoKLFUmGyydjOgK
         dFo3WjolI3L4PVgpHFDe/VzuzvobsOyNxifnVSKxps+DgRi70v3JqySTsrdRQHXqpw/N
         9YWaDU3peV/W19+uc6rK6sf29QtvXp8DUwSjJRlJXTT0cqbBvJxe1ALfFr2TNkkxS06D
         cdAfvRGLie/It1UXHT66Mury+rc8mcE9gmg/MOF60NbOqSc2bZFzYJlwmm6ZHDcFjaZd
         7FjQ==
X-Forwarded-Encrypted: i=1; AL+hErG9Yk9ThrKgXrGEH+/bzmV+/lZNQiJv/MOa8Ffgxd/EaPt+WgBwLw6cVxQ2miLLusuXn0gQz79pq40=@vger.kernel.org
X-Gm-Message-State: APuU4Z8tlWXF+i4KH65CVtukPrfB1Uqo3LrBuR7qB+jX9iP1QbRQlMi2
	t+/Axn6fANJx+UZsj7yrOXrtwBt2136wzb5STiq0hqaVdHnhfE3c6/JCXIz7PclG
X-Gm-Gg: AZFdTZcusI2NqZvaz77Enmh3h5FTMW1r0O6WKkL/Zz6ywi/Mnm8EbAXg0zTWJ45Y/Ct
	rOnC3b5n8o8Z6Gusm8q85touAqPfPhvkCP/U6EEpY8hhWDxm8QWXQngo8jrEpayoyNJmDSCUO4n
	MJfpBBtxtGRQ/8GsMKg2fJdOrJoAEUkdRqtYHAZjsZ/2OQNF7yedqDRyRi3hHfkld1sE/RRLj1k
	jDewayofnR0tKKPS2J2vA0lJ/hZTBk5Bq93C3oEUTxBcr5zOwQODhoHalEt1KG8WS/zYFwdDTHq
	UUYEi6Ur1PG4gYYbnfnYWGuHxBhdDkvQTU8PAjZfFjH9ajtNHpg+GqjOOrdy5E1aDwhsV8c+TCQ
	Ho9cZBeg9ck85e+H301J1xc+2KVuBUSAdarc6OIuVc2/1yJvRwmRsJ3+QDlmW9dRvL97+I1PdAm
	Q6Rv8HfeRXy9NvDLV8D816NMRi9vAPo0tHQd4Y5oQ6WtuX6cWUZyKsU4gFHtmLr+/IFV37BI663
	YuopXsQex/qgQNGY/rhGkrQLaD6Zzzt11LjtwXl8xYPwUoPgOxYFeNGFTnT4fSemHBvAFC1/plQ
	5NfCJKE2MgYEbExht7Gp8c+XuIcEzxzuNsJhp4thivDHwBbny4X1CiPbtXYY4/zs/n2+8Lfp8tS
	xDHQh/34GhUweVIcqNJbnvA5qovOKf1zjQAxhPiuhJmy6vic89IJ0
X-Received: by 2002:ac8:5fd1:0:b0:533:3af3:43b9 with SMTP id d75a77b69052e-55e990f596emr34806591cf.44.1796974263943;
        Thu, 10 Dec 2026 23:31:03 -0800 (PST)
Received: from localhost.localdomain ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a5638d6sm11429591cf.5.2026.12.10.23.31.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 23:31:03 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
To: sashiko-reviews@lists.linux.dev
Cc: Brian Masney <masneyb@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	linux-clk@vger.kernel.org
Subject: Re: [PATCH v7 1/6] clk: Allow handing out a clk_hw before registration is complete
Date: Fri, 11 Dec 2026 02:31:00 -0500
Message-ID: <20261211073100.24843-1-joseph@telaak.dev>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-262556@kernel.org>
References: <20261210-sf19a2890-sysm-v7-0-5a360dda8091@telaak.dev> <20261210-sf19a2890-sysm-v7-1-5a360dda8091@telaak.dev> <sashiko-outbox-262556@kernel.org>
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

On Fri, Dec 11, 2026 at 04:10:59AM +0000, sashiko-bot@kernel.org wrote:
> Can this hit a use-after-free on clk_core when a clock is unregistered?
>
> clk_hw_create_clk() assumes hw->core under clk_prepare_lock() is either
> NULL or a live clk_core, and unconditionally calls kref_get(&core->ref).
> However, clk_unregister() sets clk->core->ops = &clk_nodrv_ops and drops
> clk_prepare_lock() without clearing clk->core->hw->core, then releases the
> last reference via kref_put(&clk->core->ref, __clk_release) and frees
> clk_core:

Right, nothing clears hw->core when a clock is unregistered. As far as I
can tell that window is there without this patch too, for a consumer
that got the clk_hw from a provider just before the provider went away.
This patch adds a second way in: a provider that hands out its clk_hws
before registering them and unregisters them when its probe fails, as
the SF19A2890 clock manager in 3/6 does.

Since clk_hw_create_clk() now reads hw->core under clk_prepare_lock(),
clearing it under the same lock in clk_unregister() closes both:

	hash_del(&clk->core->hashtable_node);
	hlist_del_init(&clk->core->child_node);
	clk->core->hw->core = NULL;

A lookup that races the unregister then gets -EPROBE_DEFER instead of
a freed clk_core.

Thanks,
Joseph
