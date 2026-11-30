package example.quiz;

/** Maps canonical quiz pixels through the same centered 16:9 crop as Frame.normalize. */
public final class CenteredCropCoordinates implements QuizIntegration.Coordinates {
    private final double imageWidth, imageHeight, left, top, width, height;
    private final double screenLeft, screenTop, screenWidth, screenHeight;

    /** screenRect is the screen rectangle represented by the entire captured image. */
    public CenteredCropCoordinates(int imageWidth, int imageHeight,
            double screenLeft, double screenTop, double screenWidth, double screenHeight) {
        if (imageWidth <= imageHeight || imageHeight <= 0 ||
                !finite(screenLeft) || !finite(screenTop) ||
                !finite(screenWidth) || !finite(screenHeight) ||
                screenWidth <= 0 || screenHeight <= 0) {
            throw new IllegalArgumentException("Valid landscape image and screen rectangle required");
        }
        this.imageWidth = imageWidth;
        this.imageHeight = imageHeight;
        this.screenLeft = screenLeft;
        this.screenTop = screenTop;
        this.screenWidth = screenWidth;
        this.screenHeight = screenHeight;
        width = Math.min(imageWidth, imageHeight * 16.0 / 9.0);
        height = width * 9.0 / 16.0;
        left = (imageWidth - width) / 2.0;
        top = (imageHeight - height) / 2.0;
    }

    private static boolean finite(double value) {
        return !Double.isNaN(value) && !Double.isInfinite(value);
    }

    @Override public float screenX(int x) {
        return (float) (screenLeft + (left + (x + .5) * width / 768.0 - .5)
                * screenWidth / imageWidth);
    }

    @Override public float screenY(int y) {
        return (float) (screenTop + (top + (y + .5) * height / 432.0 - .5)
                * screenHeight / imageHeight);
    }
}
