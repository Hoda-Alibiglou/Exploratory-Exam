png("plot3.png", width=480, height=480)  # open PNG device

# 1️⃣ Plot Sub_metering_1 first
plot(
    x$Datetime,
    x$Sub_metering_1,
    type = "l",
    col = "black",
    xlab = "",
    ylab = "Energy sub metering",
    xaxt = "n"  # suppress x-axis
)

# 2️⃣ Add Sub_metering_2 and Sub_metering_3 with lines()
lines(x$Datetime, x$Sub_metering_2, col = "red")
lines(x$Datetime, x$Sub_metering_3, col = "blue")

# 3️⃣ Add x-axis with weekday labels
ticks <- seq(from = min(x$Datetime), to = max(x$Datetime), by = "days")
axis(1, at = ticks, labels = weekdays(ticks, abbreviate = TRUE))

# 4️⃣ Add legend
legend(
    "topright",
    legend = c("Sub_metering_1", "Sub_metering_2", "Sub_metering_3"),
    col = c("black", "red", "blue"),
    lty = 1
)

dev.off()  # close PNG device
