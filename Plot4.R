png("plot4.png", width=480, height=480)

# 2x2 layout
par(mfrow = c(2,2))

# --- Plot 1: Global Active Power ---
plot(
    x$Datetime,
    x$Global_active_power,
    type = "l",
    xlab = "",
    ylab = "Global Active Power",
    xaxt = "n"
)
ticks <- seq(min(x$Datetime), max(x$Datetime), by="days")
axis(1, at=ticks, labels=weekdays(ticks, abbreviate=TRUE))

# --- Plot 2: Voltage ---
plot(
    x$Datetime,
    x$Voltage,
    type="l",
    xlab="datetime",
    ylab="Voltage",
    xaxt="n"
)
axis(1, at=ticks, labels=weekdays(ticks, abbreviate=TRUE))

# --- Plot 3: Energy Sub Metering ---
plot(
    x$Datetime,
    x$Sub_metering_1,
    type="l",
    col="black",
    xlab="",
    ylab="Energy sub metering",
    xaxt="n"
)
lines(x$Datetime, x$Sub_metering_2, col="red")
lines(x$Datetime, x$Sub_metering_3, col="blue")
axis(1, at=ticks, labels=weekdays(ticks, abbreviate=TRUE))
legend(
    "topright",
    legend=c("Sub_metering_1", "Sub_metering_2", "Sub_metering_3"),
    col=c("black","red","blue"),
    lty=1,
    bty="n"  # no box around legend
)

# --- Plot 4: Global Reactive Power ---
plot(
    x$Datetime,
    x$Global_reactive_power,
    type="l",
    xlab="datetime",
    ylab="Global_reactive_power",
    xaxt="n"
)
axis(1, at=ticks, labels=weekdays(ticks, abbreviate=TRUE))

dev.off()
