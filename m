Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720123;
	b=RL32LaDk6huPh8fp4zYcShRK6PDe/gchoeW0CTdsOY5d19UTeVtZ2jZ1ueJhjJE5/Aof
	 8n4SHDHGyBDD/hHnYVU6dOpHd4gb+G36u+L9aj7x8NHgXBaqeTmLxiyxhdHBdARHQYPTm
	 a43vtuiGxNXVsoyWLjoA0zNORAZ7E+1OH7F1JbjFbHZC9bXVAErxD/CaVcdoyyAdasY33
	 Aj+FHF8gBZeOVZiv+uUItp4VRlWK35E9r8u+EdzNiB3ttwne8wCXHjQGA+vv85uq+ViYB
	 8YzcllMw8gP2nd9E1/ss+sBzLOkyrkuGr1qR60n37IBZG99SYNlGcc7xFQ5n7Y9puWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=wxiy6ttL1Q8oEKzqK+7mo0nYsB1+YGzicKvtuC4Knr0=;
	b=cL6g5UBqs5pQ8QFVzszGDHE0cQnNcuQJlG7mk8UKj/qlQ7K5AuVc8Q9JEfnXtt+ZWRe2
	 XIRpZkcW5KsJ/ovg5rUDn/aedAsRFAIPi3ZsdhvM4Jq93iKhuo2YV1XiSA4fEZnpdvjc4
	 jNd8n2OZ8NV4RUKnWuZItHYHxRcaFNF+XIMPRzwoG8pGWuMQTlCMGmlQ1GzzlLlitAUut
	 wkAa4/pmfmjUisrG9ntydhC6J7L4hmViOy1bB94nHaUqSl2D90YJg9h9i7hrrHPRN5ePD
	 +ellpONyvUp/GfIsLOFUiybLNctKELkEXhp1554mXrdpXuSi5tYBcJnF9YsZs0bJjpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LtX7gt82;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31FF6606A33F
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 22:42:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31FF6606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LtX7gt82
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-866259bd6eeso2038525a34.0
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 14:42:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720122; x=1798324922; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wxiy6ttL1Q8oEKzqK+7mo0nYsB1+YGzicKvtuC4Knr0=;
        b=LtX7gt82eMmIaRLp6bzbF3caBLMgcgI1xActoE3esSwsBRBfuQUNaObMOCoFZVdn6m
         AdviVfN+j6XRGXiwzzWETYL8MN1KqwKlB/het3wNsRnd8N1892I25VSb7GCB7Q7DHuSE
         uKiE9ufCAseul4V9xTRRdMrP50fLKvaUJillh+CCefHaxdsot9g3PBh5CKsqBX3k+nHe
         HPKmrT6V/w5y2xgMSnZTMFNKyquABe7kRmzI0ZXhsS+0D3PGyIhR1H+VgaD6/yA0fkdJ
         Fe+OieRZ4/JJ4pMA7uUM8icvjEADaf2sMXu/5+5q3eLMbVYRHs6T1CTRM3R7cS+XJu52
         FKzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720122; x=1798324922;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wxiy6ttL1Q8oEKzqK+7mo0nYsB1+YGzicKvtuC4Knr0=;
        b=IBpj4wI1f5CtxirGPZ6TYT3OiKDfmz6jpxAF2izMXJxzS9PzoQEAPU/PiCCaXn14ef
         usqd2Olt3rXPuANiFckGJqL/GjczeazO7REr0dBhy39b2xLVPRfjWiGphEiLUBIyXMGF
         mEbUTZcalJxqkp3vzXDcTpyX9Bm5v5M0tJm/J0X1NkWys740Xl34Zn/ds2RaVymnnD6/
         egW46R2+7pQVPLmedNQT8lZVq+8FmQA5LC8myJQfz2vypxfT+9rme54l5LWURtHOSa6o
         W+/H1memsvq+CP84KPg56wthkw7JcMuSNERtJeTcK68orDZXpTfTAkGk65G7sn9nfqlz
         L4Dw==
X-Gm-Message-State: AB4q+uEw1CcBQ/rwRzK8tN4nBIa5xNWU7ToGMKkm6j+qOM2TrWT/AkDv
	4D1bzFAetMnklR5+qg06abmuC0ZDhNzrhf0oJ4vtwdytG2G6UhMlhloM
X-Gm-Gg: AZFdTZfzg8b32vO8Bn3L+tveeXeEMBmcLH+XMbWIIPLEKqeRm80GZGDmhCMtfg94BZV
	XywaFaHqInHxmXgQnW73JLyi3zprZxQdp/IOlNYSNaf9yCVgAg0/Yvt27BgX/9bVroy+vwDtyUV
	+piw/7rBxp3VWHt+ey5HKb8cvFZZbDUmdCKfULtEa3Y9TB0AQh8Wm0g44JnF1/Qaz74VNtZsE+u
	hubDEAnIX8cMSZycZEOv2CeyJ1poH+0FXjzo/VDvKgU7Do1h9aasg4HNdf34V9jQ7Tbh65AX4Ko
	KK3C7vsjZNjumtFDgKjuMDQvABhSkaC6/v3dyzcj27mCYbYP1f9+2y79gGOJNWKm7nMu+a3WFC5
	QkJl993l+Tu1vLCP9UfH/zn8D+Jw/a59cHE0iPrehlFg/+FBl94eCZccW1PZxeup0dm3pU0hdgS
	K6Vg4wfmJoXzVLYpFPFaGXzvlkryKG5V1msdDUA+n38jOKkkJpFsZzdgMge7s6IgCt/vkbK2q4+
	X0H9QxTajKzQ1HFtzMGTigWCUj7DNLnWS+uOdzO67iWWqTvPt2+cWlXyxn1Aw5gWudTzqPbPqqZ
	SRceUe7tf5c2EyPom5LHY9Wa6iNfowTXCN6qGWj/2cSm1hs5eOybAGHWjla2sJVwR0uKJvMRlWH
	jDOIOPDE/BuwrBdgSSW/VC+u1NEbEpkU+2iklheJsWf0NqJjSsNvenYCMn6/tvHunCNTaPHWSEi
	raG3rb/c5bGdypUhxbuTwrm/sDbzeK0ZwuFGolf3fX04RGBqU20i2Dkl0WbjD5LSFacWJahpDGa
	I18
X-Received: by 2002:a4a:ee07:0:b0:702:dd8d:316e with SMTP id 006d021491bc7-72ec6a37505mr1704488eaf.25.1797720122076;
        Sat, 19 Dec 2026 14:42:02 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.42.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:42:01 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:44 -0700
Subject: [PATCH v5 13/25] i2c: cadence: Restore dividers only for a
 prepared clock increase
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-13-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Michal Simek <michal.simek@amd.com>, Andi Shyti <andi.shyti@kernel.org>, 
 Wolfram Sang <wsa@kernel.org>, 
 Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>, 
 linux-arm-kernel@lists.infradead.org, linux-i2c@vger.kernel.org
X-Mailer: b4 0.17-dev

If the controller rejects a faster input clock or an earlier notifier
vetoes the change, the abort handler can still rewrite the control
register. Writing the cached value can clear HOLD during a repeated
start or replace the live slave configuration with master settings.

Veto PRE if a master transfer is already active. Restore the old
dividers only on an ABORT matching a prepared increase. Update just
the live control register's divider fields and serialize slave-mode
writes so clock changes preserve the active mode and transfer bits.
If the controller is suspended, cache the dividers for runtime resume.

A runtime PM status check cannot tell whether the controller clock
is enabled during suspend or resume. Serialize the cached dividers
and their register write with the restore after clk_enable() and
stop writing before the last clk_disable(). Atomic transfers use
the same callbacks and can take an extra enable, so count those
references. If a resume fails to enable the clock, a later suspend
must not decrement an already-zero reference count or disable it
again.

Check for nested changes even while the clock is gated. Validate
and cache the proposed dividers in PRE so a resume during the clock
change restores values safe for the proposed rate. POST then applies
the actual rate if the provider delivered a different one, without
repeating the register write when PRE already installed the right
dividers.

If the input clock speeds up after probe samples its rate, probe can
overwrite the notifier's new dividers and run SCL faster than requested.
Hold the input rate stable from clk_get_rate() until the initial
dividers are cached. After that, clk_lock serializes notifier updates
with the register write in cdns_i2c_init().

Once probe releases rate protection, a clock increase can leave the
dividers stale if notifier registration failed. Fail probe on
registration errors when the common clock framework is enabled.
Without it, the registration stub always returns -ENOTSUPP.

Fixes: df8eb5691c48 ("i2c: Add driver for Cadence I2C controller")
Fixes: 8b51a8e64443 ("i2c: cadence: Implement save restore")
Cc: Michal Simek <michal.simek@amd.com>
Cc: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa@kernel.org>
Cc: Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-i2c@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/i2c/busses/i2c-cadence.c | 210 +++++++++++++++++++++++++++------------
 1 file changed, 149 insertions(+), 61 deletions(-)

diff --git a/drivers/i2c/busses/i2c-cadence.c b/drivers/i2c/busses/i2c-cadence.c
index eb690aa16d17..1751b1ec4bdb 100644
--- a/drivers/i2c/busses/i2c-cadence.c
+++ b/drivers/i2c/busses/i2c-cadence.c
@@ -17,6 +17,7 @@
 #include <linux/pm_runtime.h>
 #include <linux/pinctrl/consumer.h>
 #include <linux/reset.h>
+#include <linux/spinlock.h>
 
 /* Register offsets for the I2C device. */
 #define CDNS_I2C_CR_OFFSET		0x00 /* Control Register, RW */
@@ -175,11 +176,15 @@ enum cdns_i2c_slave_state {
  * @send_count:		Number of bytes still expected to send
  * @recv_count:		Number of bytes still expected to receive
  * @curr_recv_count:	Number of bytes to be received in current transfer
- * @input_clk:		Input clock to I2C controller
+ * @input_clk:		Input rate used for the cached dividers
  * @i2c_clk:		Maximum I2C clock speed
  * @bus_hold_flag:	Flag used in repeated start for clearing HOLD bit
  * @clk:		Pointer to struct clk
  * @clk_rate_change_nb:	Notifier block for clock rate changes
+ * @clk_guard:		Clock change that reserved the controller
+ * @clk_lock:		Serializes divider updates with clock gating and restore
+ * @clk_users:		Clock enables held by runtime PM and atomic transfers
+ * @xfer_active:		Master transfer in progress
  * @reset:		Reset control for the device
  * @quirks:		flag for broken hold bit usage in r1p10
  * @ctrl_reg:		Cached value of the control register.
@@ -210,6 +215,10 @@ struct cdns_i2c {
 	unsigned int bus_hold_flag;
 	struct clk *clk;
 	struct notifier_block clk_rate_change_nb;
+	struct clk_notifier_guard clk_guard;
+	raw_spinlock_t clk_lock;
+	unsigned int clk_users;
+	bool xfer_active;
 	struct reset_control *reset;
 	u32 quirks;
 	u32 ctrl_reg;
@@ -237,11 +246,15 @@ struct cdns_platform_data {
  * cdns_i2c_init -  Controller initialisation
  * @id:		Device private data structure
  *
- * Initialise the i2c controller.
+ * Restore the controller once per successful clock enable. Atomic transfers
+ * can enable the clock on top of the runtime PM reference.
  *
  */
 static void cdns_i2c_init(struct cdns_i2c *id)
 {
+	guard(raw_spinlock_irqsave)(&id->clk_lock);
+
+	id->clk_users++;
 	cdns_i2c_writereg(id->ctrl_reg, CDNS_I2C_CR_OFFSET);
 	/*
 	 * Cadence I2C controller has a bug wherein it generates
@@ -265,6 +278,13 @@ static int cdns_i2c_runtime_suspend(struct device *dev)
 {
 	struct cdns_i2c *xi2c = dev_get_drvdata(dev);
 
+	/* Stop notifier writes before dropping the last clock enable. */
+	scoped_guard(raw_spinlock_irqsave, &xi2c->clk_lock) {
+		if (!xi2c->clk_users)
+			return 0;
+		xi2c->clk_users--;
+	}
+
 	clk_disable(xi2c->clk);
 
 	return 0;
@@ -293,6 +313,24 @@ static int cdns_i2c_runtime_resume(struct device *dev)
 	return 0;
 }
 
+static int cdns_i2c_begin_xfer(struct cdns_i2c *id)
+{
+	guard(raw_spinlock_irqsave)(&id->clk_lock);
+
+	if (id->xfer_active)
+		return -EAGAIN;
+
+	id->xfer_active = true;
+	return 0;
+}
+
+static void cdns_i2c_end_xfer(struct cdns_i2c *id)
+{
+	guard(raw_spinlock_irqsave)(&id->clk_lock);
+
+	id->xfer_active = false;
+}
+
 /**
  * cdns_i2c_clear_bus_hold - Clear bus hold bit
  * @id:	Pointer to driver data struct
@@ -315,22 +353,41 @@ static inline bool cdns_is_holdquirk(struct cdns_i2c *id, bool hold_wrkaround)
 #if IS_ENABLED(CONFIG_I2C_SLAVE)
 static void cdns_i2c_set_mode(enum cdns_i2c_mode mode, struct cdns_i2c *id)
 {
-	/* Disable all interrupts */
-	cdns_i2c_writereg(CDNS_I2C_IXR_ALL_INTR_MASK, CDNS_I2C_IDR_OFFSET);
+	scoped_guard(raw_spinlock_irqsave, &id->clk_lock) {
+		/* Disable all interrupts */
+		cdns_i2c_writereg(CDNS_I2C_IXR_ALL_INTR_MASK,
+				  CDNS_I2C_IDR_OFFSET);
 
-	/* Clear FIFO and transfer size */
-	cdns_i2c_writereg(CDNS_I2C_CR_CLR_FIFO, CDNS_I2C_CR_OFFSET);
+		/* Clear FIFO and transfer size */
+		cdns_i2c_writereg(CDNS_I2C_CR_CLR_FIFO,
+				  CDNS_I2C_CR_OFFSET);
 
-	/* Update device mode and state */
-	id->dev_mode = mode;
-	id->slave_state = CDNS_I2C_SLAVE_STATE_IDLE;
+		/* Update device mode and state */
+		id->dev_mode = mode;
+		id->slave_state = CDNS_I2C_SLAVE_STATE_IDLE;
 
-	switch (mode) {
-	case CDNS_I2C_MODE_MASTER:
-		/* Enable i2c master */
-		cdns_i2c_writereg(id->ctrl_reg_diva_divb |
-				  CDNS_I2C_CR_MASTER_EN_MASK,
-				  CDNS_I2C_CR_OFFSET);
+		if (mode == CDNS_I2C_MODE_MASTER) {
+			/* Enable i2c master */
+			cdns_i2c_writereg(id->ctrl_reg_diva_divb |
+					  CDNS_I2C_CR_MASTER_EN_MASK,
+					  CDNS_I2C_CR_OFFSET);
+		} else {
+			/* Enable i2c slave */
+			cdns_i2c_writereg(id->ctrl_reg_diva_divb &
+					  CDNS_I2C_CR_SLAVE_EN_MASK,
+					  CDNS_I2C_CR_OFFSET);
+
+			/* Setting slave address */
+			cdns_i2c_writereg(id->slave->addr & CDNS_I2C_ADDR_MASK,
+					  CDNS_I2C_ADDR_OFFSET);
+
+			/* Enable slave send/receive interrupts */
+			cdns_i2c_writereg(CDNS_I2C_IXR_SLAVE_INTR_MASK,
+					  CDNS_I2C_IER_OFFSET);
+		}
+	}
+
+	if (mode == CDNS_I2C_MODE_MASTER) {
 		/*
 		 * This delay is needed to give the IP some time to switch to
 		 * the master mode. With lower values(like 110 us) i2cdetect
@@ -338,21 +395,6 @@ static void cdns_i2c_set_mode(enum cdns_i2c_mode mode, struct cdns_i2c *id)
 		 * trigger a timeout interrupt.
 		 */
 		usleep_range(115, 125);
-		break;
-	case CDNS_I2C_MODE_SLAVE:
-		/* Enable i2c slave */
-		cdns_i2c_writereg(id->ctrl_reg_diva_divb &
-				  CDNS_I2C_CR_SLAVE_EN_MASK,
-				  CDNS_I2C_CR_OFFSET);
-
-		/* Setting slave address */
-		cdns_i2c_writereg(id->slave->addr & CDNS_I2C_ADDR_MASK,
-				  CDNS_I2C_ADDR_OFFSET);
-
-		/* Enable slave send/receive interrupts */
-		cdns_i2c_writereg(CDNS_I2C_IXR_SLAVE_INTR_MASK,
-				  CDNS_I2C_IER_OFFSET);
-		break;
 	}
 }
 
@@ -444,7 +486,9 @@ static irqreturn_t cdns_i2c_slave_isr(void *ptr)
 			  CDNS_I2C_IXR_RX_UNF | CDNS_I2C_IXR_TX_OVF)) {
 		id->slave_state = CDNS_I2C_SLAVE_STATE_IDLE;
 		i2c_slave_event(id->slave, I2C_SLAVE_STOP, NULL);
-		cdns_i2c_writereg(CDNS_I2C_CR_CLR_FIFO, CDNS_I2C_CR_OFFSET);
+		scoped_guard(raw_spinlock_irqsave, &id->clk_lock)
+			cdns_i2c_writereg(CDNS_I2C_CR_CLR_FIFO,
+					  CDNS_I2C_CR_OFFSET);
 	}
 
 	return IRQ_HANDLED;
@@ -1102,6 +1146,10 @@ static int cdns_i2c_master_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs,
 	if (ret < 0)
 		return ret;
 
+	ret = cdns_i2c_begin_xfer(id);
+	if (ret)
+		goto out_pm;
+
 #if IS_ENABLED(CONFIG_I2C_SLAVE)
 	/* Check i2c operating mode and switch if possible */
 	if (id->dev_mode == CDNS_I2C_MODE_SLAVE) {
@@ -1128,6 +1176,8 @@ static int cdns_i2c_master_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs,
 		cdns_i2c_set_mode(CDNS_I2C_MODE_SLAVE, id);
 #endif
 
+	cdns_i2c_end_xfer(id);
+out_pm:
 	pm_runtime_put_autosuspend(id->dev);
 	return ret;
 }
@@ -1156,14 +1206,19 @@ static int cdns_i2c_master_xfer_atomic(struct i2c_adapter *adap, struct i2c_msg
 	if (ret)
 		return ret;
 
+	ret = cdns_i2c_begin_xfer(id);
+	if (ret)
+		goto out_suspend;
+
 	id->atomic = true;
 	ret = cdns_i2c_master_common_xfer(adap, msgs, num);
 	if (!ret)
 		ret = num;
 
 	id->atomic = false;
+	cdns_i2c_end_xfer(id);
+out_suspend:
 	cdns_i2c_runtime_suspend(id->dev);
-
 	return ret;
 }
 
@@ -1312,7 +1367,7 @@ static int cdns_i2c_calc_divs(unsigned long *f, unsigned long input_clk,
 static int cdns_i2c_setclk(unsigned long clk_in, struct cdns_i2c *id)
 {
 	unsigned int div_a, div_b;
-	unsigned int ctrl_reg;
+	u32 ctrl_reg, live_reg;
 	int ret = 0;
 	unsigned long fscl = id->i2c_clk;
 
@@ -1320,12 +1375,28 @@ static int cdns_i2c_setclk(unsigned long clk_in, struct cdns_i2c *id)
 	if (ret)
 		return ret;
 
+	guard(raw_spinlock_irqsave)(&id->clk_lock);
+
+	/* POST normally confirms the dividers already installed by PRE. */
+	if (id->input_clk == clk_in)
+		return 0;
+
+	id->input_clk = clk_in;
 	ctrl_reg = id->ctrl_reg;
 	ctrl_reg &= ~(CDNS_I2C_CR_DIVA_MASK | CDNS_I2C_CR_DIVB_MASK);
 	ctrl_reg |= ((div_a << CDNS_I2C_CR_DIVA_SHIFT) |
 			(div_b << CDNS_I2C_CR_DIVB_SHIFT));
 	id->ctrl_reg = ctrl_reg;
-	cdns_i2c_writereg(ctrl_reg, CDNS_I2C_CR_OFFSET);
+	/* Resume restores the cached dividers if the clock is gated. */
+	if (id->clk_users) {
+		/* Preserve the live role and transfer bits. */
+		live_reg = cdns_i2c_readreg(CDNS_I2C_CR_OFFSET);
+		live_reg &= ~(CDNS_I2C_CR_DIVA_MASK |
+			      CDNS_I2C_CR_DIVB_MASK | CDNS_I2C_CR_CLR_FIFO);
+		live_reg |= ctrl_reg & (CDNS_I2C_CR_DIVA_MASK |
+					CDNS_I2C_CR_DIVB_MASK);
+		cdns_i2c_writereg(live_reg, CDNS_I2C_CR_OFFSET);
+	}
 #if IS_ENABLED(CONFIG_I2C_SLAVE)
 	id->ctrl_reg_diva_divb = ctrl_reg & (CDNS_I2C_CR_DIVA_MASK |
 				 CDNS_I2C_CR_DIVB_MASK);
@@ -1355,9 +1426,6 @@ static int cdns_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 	struct clk_notifier_data *ndata = data;
 	struct cdns_i2c *id = to_cdns_i2c(nb);
 
-	if (pm_runtime_suspended(id->dev))
-		return NOTIFY_OK;
-
 	switch (event) {
 	case PRE_RATE_CHANGE:
 	{
@@ -1366,28 +1434,36 @@ static int cdns_i2c_clk_notifier_cb(struct notifier_block *nb, unsigned long
 		unsigned int div_a, div_b;
 		int ret;
 
-		ret = cdns_i2c_calc_divs(&fscl, input_clk, &div_a, &div_b);
+		if (clk_notifier_is_prepared(&id->clk_guard, ndata))
+			return NOTIFY_STOP;
+		/* Do not change dividers while a transfer owns the controller. */
+		scoped_guard(raw_spinlock_irqsave, &id->clk_lock) {
+			if (id->xfer_active ||
+			    !clk_notifier_prepare(&id->clk_guard, ndata))
+				return NOTIFY_STOP;
+		}
+
+		if (input_clk > ndata->old_rate)
+			ret = cdns_i2c_setclk(input_clk, id);
+		else
+			ret = cdns_i2c_calc_divs(&fscl, input_clk, &div_a, &div_b);
 		if (ret) {
+			clk_notifier_complete(&id->clk_guard, ndata);
 			dev_warn(id->adap.dev.parent,
 					"clock rate change rejected\n");
 			return NOTIFY_STOP;
 		}
 
-		/* scale up */
-		if (ndata->new_rate > ndata->old_rate)
-			cdns_i2c_setclk(ndata->new_rate, id);
-
 		return NOTIFY_OK;
 	}
 	case POST_RATE_CHANGE:
-		id->input_clk = ndata->new_rate;
-		/* scale down */
-		if (ndata->new_rate < ndata->old_rate)
+		if (clk_notifier_complete(&id->clk_guard, ndata) ||
+		    !clk_notifier_is_prepared(&id->clk_guard, ndata))
 			cdns_i2c_setclk(ndata->new_rate, id);
 		return NOTIFY_OK;
 	case ABORT_RATE_CHANGE:
-		/* scale up */
-		if (ndata->new_rate > ndata->old_rate)
+		if (clk_notifier_complete(&id->clk_guard, ndata) &&
+		    ndata->new_rate > ndata->old_rate)
 			cdns_i2c_setclk(ndata->old_rate, id);
 		return NOTIFY_OK;
 	default:
@@ -1550,16 +1626,6 @@ static int cdns_i2c_probe(struct platform_device *pdev)
 		return dev_err_probe(&pdev->dev, ret,
 				     "Failed to de-assert reset.\n");
 
-	pm_runtime_set_autosuspend_delay(id->dev, CNDS_I2C_PM_TIMEOUT);
-	pm_runtime_use_autosuspend(id->dev);
-	pm_runtime_set_active(id->dev);
-	pm_runtime_enable(id->dev);
-
-	id->clk_rate_change_nb.notifier_call = cdns_i2c_clk_notifier_cb;
-	if (clk_notifier_register(id->clk, &id->clk_rate_change_nb))
-		dev_warn(&pdev->dev, "Unable to register clock notifier.\n");
-	id->input_clk = clk_get_rate(id->clk);
-
 	ret = of_property_read_u32(pdev->dev.of_node, "clock-frequency",
 			&id->i2c_clk);
 	if (ret || (id->i2c_clk > I2C_MAX_FAST_MODE_FREQ))
@@ -1577,7 +1643,22 @@ static int cdns_i2c_probe(struct platform_device *pdev)
 
 	cdns_i2c_detect_transfer_size(id);
 
-	ret = cdns_i2c_setclk(id->input_clk, id);
+	raw_spin_lock_init(&id->clk_lock);
+	id->clk_rate_change_nb.notifier_call = cdns_i2c_clk_notifier_cb;
+	ret = clk_notifier_register(id->clk, &id->clk_rate_change_nb);
+	if (ret && IS_ENABLED(CONFIG_COMMON_CLK)) {
+		dev_err_probe(&pdev->dev, ret,
+			      "Failed to register clock notifier\n");
+		goto err_assert_reset;
+	}
+
+	/* Keep probe from overwriting newer dividers set by the notifier. */
+	ret = clk_rate_exclusive_get(id->clk);
+	if (ret)
+		goto err_clk_notifier_unregister;
+
+	ret = cdns_i2c_setclk(clk_get_rate(id->clk), id);
+	clk_rate_exclusive_put(id->clk);
 	if (ret) {
 		dev_err(&pdev->dev, "invalid SCL clock: %u Hz\n", id->i2c_clk);
 		ret = -EINVAL;
@@ -1592,19 +1673,26 @@ static int cdns_i2c_probe(struct platform_device *pdev)
 	}
 	cdns_i2c_init(id);
 
+	pm_runtime_set_autosuspend_delay(id->dev, CNDS_I2C_PM_TIMEOUT);
+	pm_runtime_use_autosuspend(id->dev);
+	pm_runtime_set_active(id->dev);
+	pm_runtime_enable(id->dev);
+
 	ret = i2c_add_adapter(&id->adap);
 	if (ret < 0)
-		goto err_clk_notifier_unregister;
+		goto err_disable_pm;
 
 	dev_info(&pdev->dev, "%u kHz mmio %08lx irq %d\n",
 		 id->i2c_clk / 1000, (unsigned long)r_mem->start, irq);
 
 	return 0;
 
-err_clk_notifier_unregister:
-	clk_notifier_unregister(id->clk, &id->clk_rate_change_nb);
+err_disable_pm:
 	pm_runtime_disable(&pdev->dev);
 	pm_runtime_set_suspended(&pdev->dev);
+err_clk_notifier_unregister:
+	clk_notifier_unregister(id->clk, &id->clk_rate_change_nb);
+err_assert_reset:
 	reset_control_assert(id->reset);
 	return ret;
 }

-- 
2.53.0

