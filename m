Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=106.10.242.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797449904;
	b=vr2WN9ljRvBRrb2bNFwZpdkztv32kjdTSBXMGIFTjcDayP9q76oylIAngpvXt0e27RfZ
	 pvprfPUsZ5ZQ9fV9C88afQnYURSAYQE3Da/dx1MjxsIu163vXY5SgBaJsLgkf+i955omN
	 roOao3Ml/FWAFnL1okhfi+YxfWjkpPzilyN2+/lXaxTOJm1ljPhr8qpZ7NjJJq+diK5xB
	 cBphw4raRcrZNwVCCrofUyIXXKiclAmpcWRhJzovxo1XmNmlg5UMz2G8CObj7huZ7p1W9
	 wHLV3/vA91qnGECuGdNP9AmQl0zPPiUEXyyCTCjMEMkc/Sk3/nupQGeLbRbbmnNR+hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449904;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wrn/fPQn388adhktpbjjmHLL11fQ6qLt1A0riVz7FGA=;
	b=QtjXqNazbxI/mMoom9AsdYloatFQ7IkM/u/YUG5nDpMUeqIOdGe14s2gTt8+0f7RzC2f
	 jvaxhAvnL1y3mAYUXIC/6Ue+y5UdJAB7rGwbLbOArGZeo14G/TosaeWb4oNlFLs69gi9K
	 HlTWTZHIX+GzLHJU3yg40+EZQgdEr7WsiJVWEYk4k0WN+vcMZVyLHi2/l3tjb4wtPh72E
	 ioQkhcOStdFiiAXAvmcZj208TNLAp3yZtA8kRUWgaaxmKWT2bTU5uy8i741x8ZJJy7VjF
	 vrk9WyxVbowoS6X6stwYInvHE3ioNOIPP2dipVM2XM0z30HPAcc18LoDImHD6DtApTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=gKFNOKB9;
	arc=none smtp.remote-ip=106.10.242.39
Received: from sonic303-22.consmr.mail.sg3.yahoo.com (sonic303-22.consmr.mail.sg3.yahoo.com [106.10.242.39])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D031C606A320
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 19:38:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D031C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=gKFNOKB9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797449902; bh=wrn/fPQn388adhktpbjjmHLL11fQ6qLt1A0riVz7FGA=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From:Subject:Reply-To:Content-Type;
 b=gKFNOKB9ZAdjIpExoONUQEnfMsC+T5fzeoyHgAlY4IXOzJS5p2ow7mSaNW/QAtH8zWr/n5o+Ltk
 bkWb2SxMaiOpMEUjW2gsViijlJi7oyd/1Ua8BcJtM+Dtg23PxX8AG9TtZY9uto/kRtOXu4l9sUJIV
 LKd7KY5bDmtldKNTo+88SUERK7dPIbCK88AO4UO//tMWB/rxamHgtbjiHYXzw59M0BYGIHtsF3rbm
 GIqIL7fg4VglRs28XtBTJlIkXNCPKOiBJygp1pI5bB+Qrd7RdzsayFk1vH4M0IPtKS9RBX0cUpj2A
 6/hA7Gg701QlntDmXsmjvqGUNTsbOGpHk4mQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797449902; bh=cNrIA1dd4NkKfBZwlfn0N4ZVgvQnPPiorbMozsNLMmM=;
 h=X-Sonic-MF:From:To:Subject:Date:From:Subject; b=iU+aR/82vI34G3FDb7QGcsAQdE4
 iDg57kpMLa81xs3WTWW5job7J29TUjTEAg6rgJaLz1Ofb1+otFkP0Bo2OHJ7tcW2dyZ96/HmO1KaN
 l9sC3WZtFMOUfYBChFFGIaxasJ+6yU3JEKnBfo+kK6X8+FWd5k6OG49+9YYW7038IUL3fd68by/oi
 DH8Xu1qQbYKlMTlRimD62YLRjlzadGbgcGP/mWp3Rdzd0hbPAYf3WTfGz8NVcqlb7ERGG0s1/P2D7
 xiKqrM92REiWc105oTwrqmSuj/JM+clx48XGj9Fx8MGZJlmTpP/YU8OEm4ogLwCm69ffk6YB/MSmZ
 g6HwTUA==
X-YMail-OSG: NN9qT5gVM1ksasAIDVCQBE4RHBObgtXtAmtnZxvw.WLWEkJ2i1JABjY1TjwaheO
 xmTx8bYS_r3daiQqGdhTvWpHYfVLrhgRtKjleZE9TDr6cao8XbF4JndOJUVcoPMHzFVbRR7Zs9hD
 bLgrppMDlSJF5hJEMnYkeed6xrniyQhWOaJstPgG0g8tybsk.prbsuXTWdCVYlYVu6Erv_kBQJYs
 lykgCH.HAzYSSpA2l6SK1KJpFACQNTofYC6Hkf9qnzVFdpEpji2mL92onKNjanOGSyRYTRxUam73
 QNd0Bx9lJ7qmVNet2goaKwexnvjB9lgwv7xG_3llJuWCbuns0h.z3G2er5I1tofjKedM9asOQ2Dq
 A5u0qKyXpggQUX7NwOkxusTvI5Z24PLF3sdA.LHDpNlvHVGK9fu1kfhB0sFHtLJroCFD_31fYLqn
 0XFZS7UYdRlDC4KzAQiSCLFpDZAvRTtRQf_n_p0Qrmzv_BQR2i.k2uLLgtfCDqAXuCU57VmRWD3D
 c03RAUMQjknIJyKMM7vpXld_4zlAY38mbFyzQ4Lp8nH6VQ9U_IJAdIihRm1oOheJjgThHNchdN9p
 qPCgEQBwVwuS7l8fFreON7g0P.OizIDfgma6aSpJjo00hMEx5hD6eZlggEGd00BJ.Ss1EVTmMuOq
 1Jav8i6jJE5JIHE9pI2EoVsrmdzDJMOx2oH0eq72v_fepVb9B36C6dAZiaKXR7mPZ0FViYyxa07X
 mh8dsOJ1T4K202zGVeawtQL9WW3gveob0V5i5EYaY8A2kt_9Q6DxMTYJfsSte7lfMpMrtMubbhnn
 UYusrynZuYlKrsF4Pn7HWO4gh.Zxn.Z.elG0KC8jmurGdv.Ma2j7c_keX.FPLOFMyxZJwdpLaVtg
 DCg3DNyaS_wD4c45G.gGcT5hjYEgkKWiw8cV84JAmFD_M8TKId4opMqp8uYpX4Vkz8bMrhcsOopl
 5u7yYyem6NZRCLmObFpYVXYP7cmpEU1FKLNE_SIDl_A9mi0b6qIFrK5m1XIqoCvJ0meFQ0rl5FtR
 grCiq59jEAscWaN6Btyuakm4WgJFjjMqrX74eH0fPgJeuF66O42QGEhaJ6F.Puu2dlyqV_B8n.WV
 o_zqNzhaADxxUDcSKS1NAJg_UEasfBRuC0GFmsu1e22ZT5dYyFaE2PQceBDE.XpyHUkYOvg3RDQt
 5hMkbLbHCoe.t_agk76fUAAdz4avsaW4cZcuwXUx88rhT4bXbzJiOj3vfSoKhGWOUjVRmdbiJANK
 IQZnL9gGul4BGwWUtNHxAcafbYpS7ay4yGQzr8gf5a5tYL1xkT4gV0Bi2hugYzYwLGNR1WoEFZxR
 cw7Rx1xW2hqdCnv.gWnIdL0bIS50aP54z5BaHLcsJBzoCNaXS3_Op2vwklTrcaBvrwjLi27BudPv
 I8tpvgg.5MyA6EDmnwJWHoYKCPe.DQzmBNCiFnSvFEUrb23FAT8rqXd7yGTTN9R69XsZdl7uoACB
 w.0hNmUJjGE0wYo8rCnOOzFEb2b1COGKdqvJ7dA_MywCpzN42OwB_S13Ut65YsIogZLKpQuvCiIS
 9gavQspp8dmegV2Xu2TOYGRGwmVFJykFEKaCiXpKj3r3cJdxRdmwZP_9suIiR5g1mL8rKgBPz2OF
 _7cnqz2_9yaFl7dXTXCZFBviHhokp3oA6jheJ_pw1G2jySph3qViX82SXQKbkxonY6xypyVc1Zev
 00hA3gw2a63oRk5E8gyiJsOOIU8r85fC_nh1YxydVo_M_k9GTIKOjJwrh1HP4_TfnuwA2S78D.63
 3TmcGiJUF0OgNOQ7NM9U1DAcUX4dOos.oNAUrh5ougYNPTOSRrykjsBunkSvPuO0QaMF9YT9Lwjh
 HCovmOthN.iv5ZIrsFHGUH.0lC6GcHqR_QQbhlizM8_76tlCpp.a7DzcKmtQuoPVaFuJh7W5DIfs
 Y2tgiYHFjyk_972PqKmMtUcn0cgBW6KIXHuVyMzczO8U5ZT98FsFGaYSlNb31Uo_8yWWcVDRk76e
 _5Y5I92ue8eDItROADM6KMEf0UW7jTieNuamDRZ8C_DU.zkl07k927hn64th0GTOjhUFARtfp4IB
 dsfH5.nM.M2BB9bHbCf7OJZgz6e4w1LGi535msLYeACLiYvdHQas.0HdqQO57Dq_LbAvKVE83.FB
 eyH9hThsoVkyt5Pbp5Rhfrix_RCX3SJomcdX3C0VTxHMHeBX9Bu6XPwpd73pHGwwDMKZ1c77dYVN
 KSSW3T8GJLK1Nq7w78WJJJ41PGwlPyDACCOK8XZOJ79IL5vdK0w--
X-Sonic-MF: <venkat.yadlapati@yahoo.com>
X-Sonic-ID: 0c3150e5-80d8-4841-b8ae-6eefa4fa9c2e
Received: from sonic.gate.mail.ne1.yahoo.com by sonic303.consmr.mail.sg3.yahoo.com with HTTP; Wed, 16 Dec 2026 19:38:22 +0000
Received: by hermes--production-sg3-5ff9d6888d-2hxpk (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 3b4dc3819756228ab23430481df02433;
          Wed, 16 Dec 2026 19:38:17 +0000 (UTC)
From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
To: Roman Vivchar <rva333@protonmail.com>
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	angelogioacchino.delregno@collabora.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	matthias.bgg@gmail.com,
	p.zabel@pengutronix.de,
	ehristev@kernel.org,
	chun-jie.chen@mediatek.com,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 2/4] clk: mediatek: Add MT6983 basic clock support
Date: Thu, 17 Dec 2026 01:08:06 +0530
Message-ID: <20261216193810.868483-1-venkat.yadlapati@yahoo.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <r1C4oAZOdlJxURoBFgYTWowxqaLFbq73QyXk3-KYmrvg2g2cENK74vV3LWbEQymtPW3s26YpaikfAhFtFpVdYR5OmHK0yf0oB9T-Fdr6mdM=@protonmail.com>
References: <r1C4oAZOdlJxURoBFgYTWowxqaLFbq73QyXk3-KYmrvg2g2cENK74vV3LWbEQymtPW3s26YpaikfAhFtFpVdYR5OmHK0yf0oB9T-Fdr6mdM=@protonmail.com>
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

Hi Roman,

Sorry, the v2 link in my previous mail is wrong. The right one is:
https://lore.kernel.org/r/20261217-aries-clk-v2-0-812507bed2a1@yahoo.com

Best regards,
Venkat
