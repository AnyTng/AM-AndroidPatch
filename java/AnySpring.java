
/** A damped spring solved in closed form, so a dropped frame changes nothing about where it goes. */
final class AnySpring {
    float x;
    float v;
    float to;
    private float w = 20f;
    private float z = 1f;
    private float wait;

    AnySpring(float x) {
        this.x = x;
        this.to = x;
    }

    void go(float to, float omega, float zeta, float delay) {
        if (this.to != to) wait = delay;
        this.to = to;
        w = omega;
        z = zeta;
    }

    void snap(float to) {
        x = to;
        this.to = to;
        v = 0f;
        wait = 0f;
    }

    boolean idle() {
        return x == to && v == 0f;
    }

    /** False once it rests. [eps] is the distance nobody sees. */
    boolean step(float dt, float eps) {
        if (idle()) return false;
        if (wait > 0f) {
            wait -= dt;
            if (wait > 0f) return true;
            dt = -wait;
            wait = 0f;
        }
        float d = x - to;
        float e = (float) Math.exp(-z * w * dt);
        if (z >= 1f) {
            float b = v + w * d;
            x = to + (d + b * dt) * e;
            v = (b - w * (d + b * dt)) * e;
        } else {
            float wd = w * (float) Math.sqrt(1f - z * z);
            float c = (v + z * w * d) / wd;
            float cos = (float) Math.cos(wd * dt);
            float sin = (float) Math.sin(wd * dt);
            x = to + e * (d * cos + c * sin);
            v = e * ((c * wd - z * w * d) * cos - (d * wd + z * w * c) * sin);
        }
        if (Math.abs(x - to) < eps && Math.abs(v) < eps * 20f) {
            x = to;
            v = 0f;
            return false;
        }
        return true;
    }
}
