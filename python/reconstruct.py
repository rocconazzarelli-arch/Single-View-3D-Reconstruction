"""A compact Python version of the calibration and reconstruction in ``src/main.m``.

From the same points marked by hand on the photo it recovers the three vanishing points, the camera,
the size of the cabinet and where the photo was taken from. The only measure given is the cabinet's
length: one metre.

    pip install numpy
    python python/reconstruct.py
"""

import numpy as np

#: Corners marked on the photo, with the letters used in the report.
POINTS = {name: np.array(xy, float) for name, xy in dict(
    a=(305, 714), b=(384, 235), c=(775, 296), d=(1076, 342), e=(1321, 371), f=(804, 708), g=(1162, 704), h=(1442, 699), i=(422, 778),
    j=(1189, 751), k=(463, 454), n=(719, 472), o=(944, 491), p=(1142, 501), q=(402, 251), r=(777, 299), s=(1074, 343), t=(1313, 378)).items()}
#: Edges of the cabinet that are parallel in the real world.
EDGES = {"width": ["be", "ah", "ij"], "height": ["ab", "fc", "gd", "he"], "depth": ["qk", "rn", "so", "tp", "ai", "hj"]}


def vanishing_point(pairs):
    """The point closest to every line of a family, each weighted by its length."""
    lines = []
    for first, second in pairs:
        u, v = POINTS[first], POINTS[second]
        line = np.cross([*u, 1.0], [*v, 1.0])
        lines.append(line / np.linalg.norm(line[:2]) * np.linalg.norm(u - v) * [1, 1, 1e-3])
    x, y, w = np.linalg.svd(np.array(lines))[2][-1]
    return np.array([x / w, y / w]) * 1e3


def calibrate(width, height, depth):
    """Focal length and principal point from three orthogonal vanishing points (square pixels)."""
    centre = np.linalg.solve(np.array([depth - height, width - height]), [width @ (depth - height), depth @ (width - height)])
    focal = np.sqrt(-(width - centre) @ (depth - centre))
    return np.array([[focal, 0, centre[0]], [0, focal, centre[1]], [0, 0, 1]])


class Scene:
    """Axes: X along the cabinet, Y into the wall, Z up. Origin in the front, bottom, left corner."""

    def __init__(self, length=1.0):
        self.vanishing = {name: vanishing_point(edges) for name, edges in EDGES.items()}
        self.K = calibrate(*(self.vanishing[name] for name in ("width", "height", "depth")))
        ray = lambda p: np.linalg.inv(self.K) @ [*p, 1.0]  # noqa: E731
        a = ray(POINTS["a"])
        axes = []
        for name, towards in (("width", "h"), ("depth", "i"), ("height", "b")):
            axis = ray(self.vanishing[name])
            axis /= np.linalg.norm(axis)
            step = self.K @ (a + 1e-3 * axis)  # choose the sign that moves towards the next corner
            if (step[:2] / step[2] - POINTS["a"]) @ (POINTS[towards] - POINTS["a"]) < 0:
                axis = -axis
            axes.append(axis)
        u, _, v = np.linalg.svd(np.array(axes).T)
        self.R = u @ np.diag([1, 1, np.sign(np.linalg.det(u @ v))]) @ v
        distance = length / self._along(0, a, ray(POINTS["h"]))
        self.t = distance * a
        self.length, self.height, self.depth = length, distance * self._along(2, a, ray(POINTS["b"])), distance * self._along(1, a, ray(POINTS["i"]))
        self.camera = -self.R.T @ self.t

    def _along(self, axis, start, ray):
        """How far to go from ``start`` along an axis to meet the line of sight of another corner."""
        direction = self.R[:, axis]
        return np.linalg.lstsq(np.column_stack([ray, -direction]), start, rcond=None)[0][1]

    def corners(self):
        x, y, z = self.length, self.depth, self.height
        return np.array([[0, 0, 0], [x, 0, 0], [x, 0, z], [0, 0, z], [0, y, 0], [x, y, 0], [x, y, z], [0, y, z]])

    def project(self, points):
        image = (self.K @ (self.R @ np.atleast_2d(points).T + self.t[:, None])).T
        return image[:, :2] / image[:, 2:]


if __name__ == "__main__":
    scene = Scene()
    for name, (x, y) in scene.vanishing.items():
        print(f"Vanishing point, {name:<7} ({x:7.0f}, {y:7.0f}) px")
    print(f"\nFocal length     {scene.K[0, 0]:.0f} px")
    print(f"Principal point  ({scene.K[0, 2]:.0f}, {scene.K[1, 2]:.0f}) px, in a photo of 1600 x 1200")
    print(f"Cabinet          {scene.length:.2f} m long, {scene.height:.2f} m high, {scene.depth:.2f} m deep")
    print("Camera           {:+.2f} m along, {:.2f} m in front, {:+.2f} m from the bottom edge".format(scene.camera[0], -scene.camera[1], scene.camera[2]))
    error = np.linalg.norm(scene.project(scene.corners()[:6]) - np.array([POINTS[name] for name in "ahebij"]), axis=1)
    print(f"Check            the model falls within {error.max():.0f} px of every marked corner")
