Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796295675;
	b=CJM2PG8barra/u3k/f4RDp4ejZxXsgef2VFOx+SoRHq5oPY0LY42sV2hhNpyNY/7ftj8
	 JVav3fkyL8fXIKx8G5KbLPD7Vy3HoHZupgTUJeY1hIV8u2pPy700JdqLtv0727J4SJIlK
	 f3ZlT7D/cbMp7/ZhiWxS5LZQ5hayTmwJneazFMlDHNLQmrwt28zdbfrRbxy5ne3Gjday5
	 WzicCl7gd8n5OzS1L5Y9dZLtgnVWfcamiBYy1jKO5DMKmCwwo8xxSQQBqXhlpq7XCJzxg
	 LqGAAxA0JBIx5iOevvo2aIiVkym5rN49PfUU+wNJxHa0KNYGnesJ71dcfBNsRVpupAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295675;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:X-Spam-Level:
	 X-Spam-Flag;
	bh=gSk1Me+mWD+LnqIdZ865Pq/0KywHEWjbJPScqSYmzGg=;
	b=bZjwFv1DhyNwezm/2YiuoYM9lxrYbsx/eRlvNBg7iJdHFTt4Po7vBv7oR6o/F8OQUiKB
	 3sjzuhXitdybrTcpOuOVu4mm34l5d7XaDFk5nExLHXGtTkCoXxoK2nEjfoYR5ap7vkho5
	 z3FYxowvNlBzwytqJ/2zNRT2vl9NmxBevrbBgmszGVcVxqXRGP2IgW8aiMwW/14S8au5E
	 WinaDuRf+79VpWltVH0p0YR+sHj6VmkwxkMek/QlHQ5vGIcaeL2AYjjOd7PAnS6AxjmvG
	 9vN2ezrP2kVfrxAwmYUIwQunY8SxWLex3hqEtyMD4HFPY2mHG876rp4YF6vnFhDNRqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=AgqU4Gvt;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=szsVZx6u;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=njbo6LPr;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Zxgw7zK0;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3C66606A32F;
	Thu,  3 Dec 2026 11:01:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3C66606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=AgqU4Gvt;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=szsVZx6u;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=njbo6LPr;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Zxgw7zK0
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 2246D1FBA0;
	Thu,  3 Dec 2026 11:01:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796295666; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gSk1Me+mWD+LnqIdZ865Pq/0KywHEWjbJPScqSYmzGg=;
	b=AgqU4Gvt6TdGSKgWyiZE2PIoOuUrkd4LwKYmENDfLUFJylbG/PnprA1Jpc2/dFv7OhUUwY
	fpXZJNCvA8QWeZ1z06Ub3yfVOjK8b2HJe9FfHlQfBk91RAcMb36yue2LWN755oHs69TiKF
	uB+OW3q+gasV/nOY8k840Xy5QvXRjBA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796295666;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gSk1Me+mWD+LnqIdZ865Pq/0KywHEWjbJPScqSYmzGg=;
	b=szsVZx6uqdTJiull6uNcGg9KldiswdTsqLxP7B8eU4ddwpksnaTUArCxypTig7yAeB0NJs
	1XfkXLnajztFVUCw==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796295665; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gSk1Me+mWD+LnqIdZ865Pq/0KywHEWjbJPScqSYmzGg=;
	b=njbo6LPrAc7LXKkZ6zNaHGD4rHO5WDznqmsV+YLhU/Wwrg7P48NrIYpwdyJc4zVsP1mqHu
	zPA/YD6K4puHb5V8vYkVB1h1Nfl/RPDKx2JSlfQOLgP6lJMNZlVcxjmUpCP0jRvSM6uMuO
	X3Smkx9Q0jftf/zpe3oCw1fY45Q7nG8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796295665;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gSk1Me+mWD+LnqIdZ865Pq/0KywHEWjbJPScqSYmzGg=;
	b=Zxgw7zK0pkzZpbnDmg5e2MEVLPtePEeFMHuq+I2g9YU23G0beSqryp9WofXLAnchJCxyHv
	+tXUQKcQdtDqdTCw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 72B59134F6;
	Thu,  3 Dec 2026 11:01:04 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id p/IcDfBLEWuuQgAAD6G6ig
	(envelope-from <pvorel@suse.cz>); Thu, 03 Dec 2026 11:01:04 +0000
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
	konradybcio@kernel.org,
	krzk+dt@kernel.org,
	krzysztof.kozlowski@oss.qualcomm.com,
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
Subject: Re: [PATCH v17 6/8] dt-bindings: firmware: qcom,scm: Document SM7250
Date: Thu,  3 Dec 2026 12:01:01 +0100
Message-ID: <20261203110101.228913-1-pvorel@suse.cz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201-sm7250-v17-6-1477c54422e1@gmail.com>
References: <20261201-sm7250-v17-6-1477c54422e1@gmail.com>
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
X-Spamd-Result: default: False [-10.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[27];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_CC(0.00)[kernel.org,redhat.com,vger.kernel.org,baylibre.com,oss.qualcomm.com,gurudas.dev,arm.com,gmail.com,intel.com,linaro.org,suse.cz];
	TAGGED_RCPT(0.00)[clk,dt];
	FROM_HAS_DN(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:email,imap1.dmz-prg2.suse.org:helo];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	FREEMAIL_TO(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Spam-Score: -10.30
X-Spam-Level: 
X-Spam-Flag: NO

Obviously correct.

Reviewed-by: Petr Vorel <pvorel@suse.cz>

Kind regards,
Petr

           - qcom,scm-sm8150
           - qcom,scm-sm8250
           - qcom,scm-sm8350
