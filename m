Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796295509;
	b=RWZih7xj+E7Nn//fSeZJYcy7tggMZ10qPmLfBRX59VML3IYhvQTbovyBZ2RImlQa3t16
	 oYxIi6Bi/pxgrqIkGlBdSYF+HlOvak/mZfmyD78OlbtRut2SDlGZSElyWuh7DVNTrWuB6
	 3m/TlJzNqhMyaZAQwFeLSqv9Mo6LqJOl8dPsUecmRnvV2oe7mfCbbVYUaI3hLZD3b609J
	 sy2gXLHyN2KZ+MaSEoMIHKjJy0L1DeKr4/wXP++LMVCMV1JfRzHRujnAokvjgZu5u8Exs
	 k5Lq5mQ0MMJhgtl96jYgV6mq5RiaZzpW94UpREQRCaQ31/uwPlKCes/PUmDKPIdBuaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295509;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Level:X-Spamd-Result:
	 X-Spam-Score;
	bh=GTPZgyZIKz6FVoZNyD58o/gR7T5IpB/ubGSiO9AM3sw=;
	b=AyChGfPFDJnS3Vd1pc0fhzysKQqCBmsFoITEruHKpLYDsUIot73eZAGtFhh83VEX4JeS
	 8EHan/yGN9S99/+v2iINJP2cewj+0IDIfqVvGiPaBJPZ5BqBhRAD+9WaRJZXtii3F7HK3
	 UvKLaRg2tMVAYTMJyf0AuCxkuooRlT1vHPEj25c7Kj00zwnQRTpaUOEE3AzAFJakeWYDL
	 QAiXeLZ6f3zl2Dh8hgMoSYo/xOdz0IO77rOI8O8js0UUyN7PWjSd/cck0sJh+PAjTCBmR
	 JqRSfOOWqVZsaycNMyx6r5fXnvpea9Dxntl3OW/lAKM/dsp1pG6ZxsoNOegvH26XItA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=dk5eN0Un;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=2mhF729m;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=VbPwIGNX;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=zMIMWWkr;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED083606A339;
	Thu,  3 Dec 2026 10:58:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED083606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=dk5eN0Un;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=2mhF729m;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=VbPwIGNX;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=zMIMWWkr
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 6AF9A20C6E;
	Thu,  3 Dec 2026 10:58:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796295492; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GTPZgyZIKz6FVoZNyD58o/gR7T5IpB/ubGSiO9AM3sw=;
	b=dk5eN0Unay+RQB/TRH+DtDoth2gK/RwnQmzxJUnEcptRTd3g3OG69/pbD/Q2+Al7V4fPl+
	LwGeGaa8549OjXfnKlNej2fUVnbkQGi8WsHsyyKQkBCzDdSPfpCKDKTBEkrMH+2gTOsUck
	VZrKTRsoYVbieuzb98u2cEA7+oD45wg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796295492;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GTPZgyZIKz6FVoZNyD58o/gR7T5IpB/ubGSiO9AM3sw=;
	b=2mhF729mWcLqyMWqZnX3NWM43/Asp4OewaIc1DhkkGPTafThPlyhnRd93/ahce3zh9ZU1z
	w0d4md2YJ3leLkDg==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796295491; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GTPZgyZIKz6FVoZNyD58o/gR7T5IpB/ubGSiO9AM3sw=;
	b=VbPwIGNXPjyKeg99TMSDm/LyIGH/2ON0Ucqezb0yUXWaPKHm2wNZO5N6TrozRvs3w03V21
	6HF5eSxrVLsC3RL6duJotAug9UKcEYqYer6epqbbweWCajAl+jbbmltd07Jdb3ftg8nKI8
	J48N7vIJS8Sg6aoQdIZXVaTIW+g9pb8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796295491;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GTPZgyZIKz6FVoZNyD58o/gR7T5IpB/ubGSiO9AM3sw=;
	b=zMIMWWkrrNA7Ljq1ER30rfHs6MRx9IG9bHnHKeWNF3Vt4nPAM4VthwSWC+xJw8x59sEmPn
	CaeYcpV9R/d+cWDA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id B0143134F6;
	Thu,  3 Dec 2026 10:58:10 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id yB5hGkJLEWt5PwAAD6G6ig
	(envelope-from <pvorel@suse.cz>); Thu, 03 Dec 2026 10:58:10 +0000
From: Petr Vorel <pvorel@suse.cz>
To: sreeshankar0910@gmail.com
Cc: abelvesa@kernel.org,
	amitk@kernel.org,
	andersson@kernel.org,
	bmasney+clk@redhat.com,
	conor+dt@kernel.org,
	daniel.lezcano@kernel.org,
	devicetree@vger.kernel.org,
	jbrunet+clk@baylibre.com,
	konrad.dybcio@oss.qualcomm.com,
	konradybcio@kernel.org,
	krzk+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux@gurudas.dev,
	lukasz.luba@arm.com,
	mani@kernel.org,
	rafael@kernel.org,
	robh@kernel.org,
	robimarko@gmail.com,
	rui.zhang@intel.com,
	sboyd@kernel.org,
	thara.gopinath@gmail.com,
	viresh.kumar@linaro.org,
	Petr Vorel <pvorel@suse.cz>
Subject: Re: [PATCH v17 5/8] thermal/qcom/lmh: Add support for Qualcomm SM7250
Date: Thu,  3 Dec 2026 11:58:05 +0100
Message-ID: <20261203105805.227437-1-pvorel@suse.cz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201-sm7250-v17-5-1477c54422e1@gmail.com>
References: <20261201-sm7250-v17-5-1477c54422e1@gmail.com>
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
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-10.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[99.99%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	ARC_NA(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_CC(0.00)[kernel.org,redhat.com,vger.kernel.org,baylibre.com,oss.qualcomm.com,gurudas.dev,arm.com,gmail.com,intel.com,linaro.org,suse.cz];
	RCPT_COUNT_TWELVE(0.00)[27];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:email,imap1.dmz-prg2.suse.org:helo];
	TAGGED_RCPT(0.00)[clk,dt];
	FREEMAIL_TO(0.00)[gmail.com];
	URIBL_BLOCKED(0.00)[suse.cz:email,imap1.dmz-prg2.suse.org:helo];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_HAS_DN(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_SOME(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Spam-Score: -10.30

LGTM.

Reviewed-by: Petr Vorel <pvorel@suse.cz>

Kind regards,
Petr
