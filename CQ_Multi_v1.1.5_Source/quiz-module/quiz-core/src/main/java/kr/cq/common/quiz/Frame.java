package kr.cq.common.quiz;

public final class Frame {
    public static final int HEIGHT = 432;
    public static final int WIDTH = 768;
    public final boolean landscape;
    public final int[] pixels;

    public Frame(int[] iArr) {
        this(iArr, true);
    }

    private Frame(int[] iArr, boolean z) {
        if (iArr == null || iArr.length != 331776) {
            throw new IllegalArgumentException("768x432 pixels required");
        }
        this.pixels = iArr;
        this.landscape = z;
    }

    public Frame copy() {
        return new Frame((int[]) this.pixels.clone(), this.landscape);
    }

    public static Frame normalize(int[] iArr, int i, int i2) {
        int[] iArr2 = iArr;
        int i3 = i;
        int i4 = i2;
        if (i3 < 1 || i4 < 1 || iArr2 == null || ((long) i3) * ((long) i4) != iArr2.length) {
            throw new IllegalArgumentException("Invalid frame");
        }
        if (i3 <= i4) {
            return new Frame(new int[331776], false);
        }
        double d = i3;
        double d2 = i4;
        double dMin = Math.min(d, (d2 * 16.0d) / 9.0d);
        double d3 = (9.0d * dMin) / 16.0d;
        double d4 = (d - dMin) / 2.0d;
        double d5 = (d2 - d3) / 2.0d;
        int[] iArr3 = new int[331776];
        int i5 = 0;
        while (i5 < 432) {
            int i6 = i4 - 1;
            int[] iArr4 = iArr3;
            double d6 = d4;
            double dMax = Math.max(0.0d, Math.min(i6, ((((((double) i5) + 0.5d) * d3) / 432.0d) + d5) - 0.5d));
            int i7 = (int) dMax;
            int iMin = Math.min(i6, i7 + 1);
            double d7 = d5;
            double d8 = dMax - ((double) i7);
            int i8 = 0;
            while (i8 < 768) {
                int i9 = i3 - 1;
                double d9 = d3;
                int i10 = i5;
                double dMax2 = Math.max(0.0d, Math.min(i9, (d6 + (((((double) i8) + 0.5d) * dMin) / 768.0d)) - 0.5d));
                int i11 = (int) dMax2;
                int iMin2 = Math.min(i9, i11 + 1);
                double d10 = dMin;
                double d11 = dMax2 - ((double) i11);
                int i12 = i7 * i3;
                int i13 = iArr2[i12 + i11];
                int i14 = iArr2[i12 + iMin2];
                int i15 = iMin * i3;
                int i16 = iArr2[i11 + i15];
                int i17 = iArr2[i15 + iMin2];
                int i18 = -16777216;
                int i19 = 0;
                while (i19 <= 16) {
                    double d12 = 1.0d - d11;
                    double d13 = 1.0d - d8;
                    i18 |= ((int) ((((((((double) ((i13 >> i19) & 255)) * d12) * d13) + ((((double) ((i14 >> i19) & 255)) * d11) * d13)) + ((((double) ((i16 >> i19) & 255)) * d12) * d8)) + ((((double) ((i17 >> i19) & 255)) * d11) * d8)) + 0.5d)) << i19;
                    i19 += 8;
                    iMin = iMin;
                    i13 = i13;
                    i14 = i14;
                }
                iArr4[(i10 * WIDTH) + i8] = i18;
                i8++;
                iArr2 = iArr;
                i3 = i;
                i5 = i10;
                d3 = d9;
                dMin = d10;
            }
            i5++;
            iArr2 = iArr;
            i3 = i;
            i4 = i2;
            iArr3 = iArr4;
            d4 = d6;
            d5 = d7;
        }
        return new Frame(iArr3);
    }

    public static int gray(int i) {
        return (((((i >> 16) & 255) * 77) + (((i >> 8) & 255) * 150)) + ((i & 255) * 29)) >> 8;
    }
}
