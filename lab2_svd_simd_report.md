# Lab2 SIMD Programming Report: SVD Operator

## 1. Problem Description

This experiment chooses the matrix SVD topic.  For a real matrix `A` with `m >= n`, the program computes

```text
A = U * S * V^T
```

where `U` and `V` are orthogonal matrices and `S` is diagonal after convergence.  The framework first reduces `A` to an upper bidiagonal matrix by Householder transformations, then applies the Golub-Kahan SVD iteration with Givens rotations.

The SIMD subproblem is to accelerate the dense vector/matrix operations inside these two phases while preserving numerical correctness.

## 2. SIMD Design

### 2.1 Data Layout

`Matrix` stores elements in row-major order.  I added:

```cpp
double *row_data(int r);
const double *row_data(int r) const;
```

This exposes contiguous row slices to SIMD intrinsics without changing the public `at(r, c)` interface used by the original framework.

### 2.2 Platform Strategy

The implementation supports:

| Platform macro | SIMD width | Intrinsics |
| --- | ---: | --- |
| `__AVX__` | 4 doubles | AVX |
| `__SSE2__` | 2 doubles | SSE2 |
| `__aarch64__` | 2 doubles | NEON |
| otherwise | scalar | fallback loops |

The compile-time macro `SVD_DISABLE_SIMD` disables manual SIMD and is used to build a scalar baseline.

### 2.3 Householder Bidiagonalization

The original TODO contains several operations of the form:

```text
w = v^T * B
B = B - beta * v * w
wU = U * v
U = U - beta * wU * v^T
```

I implemented SIMD helper kernels:

```cpp
simd_sum_squares(x, len)
simd_dot(a, b, len)
simd_add_scaled(dst, src, scale, len)
```

For left Householder application, `w[j] += v[i] * B[k+i][k+j]` is reorganized as row-wise contiguous updates to `w`.  For right Householder application and accumulation into `U`/`V`, each dot product and row update is vectorized over contiguous matrix rows.

### 2.4 Givens Rotations

In the GKH phase, the left multiplication of two matrix rows:

```text
row0[j] = c * a + s * b
row1[j] = -s * a + c * b
```

is vectorized in `apply_left_rows`.  This is a natural SIMD target because both rows are contiguous.  Right-column rotations remain scalar because row-major storage makes the two target columns strided; changing this would require a larger data-layout or blocking refactor.

## 3. Correctness Checks

The program verifies every test case with:

| Check | Meaning |
| --- | --- |
| `||A-U*S*V^T||_F` | reconstruction error |
| relative reconstruction error | scale-independent reconstruction error |
| `||U^T U-I||_F`, `||V^T V-I||_F` | orthogonality errors |
| diagonal structure error | off-diagonal residual after convergence |
| descending order error | singular values sorted descending |
| nonnegative diagonal | singular values are nonnegative |

All five framework cases pass with seed `20260410`.

## 4. Experimental Results

Environment: local Windows x86_64 MinGW g++ 7.3.0.  Command seed: `20260410`.

### 4.1 Manual SIMD vs Scalar Baseline

Build commands:

```sh
g++ -std=c++11 -O2 -DSVD_DISABLE_SIMD main.cpp bidiagonalization.cpp gkh.cpp -o main_scalar.exe
g++ -std=c++11 -O2 -mavx main.cpp bidiagonalization.cpp gkh.cpp -o main_simd.exe
```

1000x1000 random matrix timing:

| Version | Bidiagonalization ms | GKH ms | Total ms | Pass |
| --- | ---: | ---: | ---: | --- |
| Scalar baseline | 1976.95 | 4329.68 | 6306.63 | 5 / 5 |
| Manual AVX SIMD | 980.55 | 3923.41 | 4903.96 | 5 / 5 |

Speedup:

| Phase | Speedup |
| --- | ---: |
| Bidiagonalization | 2.02x |
| GKH iteration | 1.10x |
| Total measured phases | 1.29x |

### 4.2 Compiler Optimization Level

Build commands:

```sh
g++ -std=c++11 -O0 -mavx main.cpp bidiagonalization.cpp gkh.cpp -o main_simd_o0.exe
g++ -std=c++11 -O1 -mavx main.cpp bidiagonalization.cpp gkh.cpp -o main_simd_o1.exe
g++ -std=c++11 -O2 -mavx main.cpp bidiagonalization.cpp gkh.cpp -o main_simd.exe
```

1000x1000 random matrix timing:

| Optimization | Bidiagonalization ms | GKH ms | Pass |
| --- | ---: | ---: | --- |
| `-O0` | 3936.01 | 37120.40 | 5 / 5 |
| `-O1` | 1113.01 | 6174.29 | 5 / 5 |
| `-O2` | 980.55 | 3923.41 | 5 / 5 |

The GKH phase benefits strongly from compiler optimization because it contains many small helper calls, scalar control flow, and repeated Givens rotations.  The Householder phase also improves, but the hand-written SIMD kernels already remove much of the inner-loop arithmetic cost.

## 5. Analysis

The largest acceleration appears in bidiagonalization because its dominant operations are dense dot products and scaled row updates.  These operations map directly to SIMD loads, multiply/adds, and stores over contiguous row-major memory.

The GKH phase accelerates less because only left row rotations are contiguous.  Right column rotations access strided memory and are left scalar to avoid a risky data-layout rewrite.  In addition, GKH has convergence-dependent control flow and many small rotations, so arithmetic vectorization covers a smaller fraction of total runtime.

Floating-point results differ slightly between scalar and SIMD versions because reductions are grouped differently, but all errors remain far below the framework tolerances.

Assembly was generated with:

```sh
g++ -std=c++11 -O2 -mavx -S bidiagonalization.cpp -o bidiagonalization_avx.s
g++ -std=c++11 -O2 -mavx -S gkh.cpp -o gkh_avx.s
```

The generated assembly contains AVX vector instructions such as `vmovupd`, `vmulpd`, and `vaddpd` in both `bidiagonalization_avx.s` and `gkh_avx.s`, confirming that the manual SIMD paths are compiled into vector operations.  On the course Linux server, `perf stat ./main 20260410` and `perf record ./main 20260410` can be used for hardware-counter profiling; this local Windows run used wall-clock timing and assembly inspection because `perf` is not available.

## 6. How To Run

SIMD version:

```sh
g++ -std=c++11 -O2 -mavx main.cpp bidiagonalization.cpp gkh.cpp -o main_simd.exe
./main_simd.exe 20260410
```

Scalar baseline:

```sh
g++ -std=c++11 -O2 -DSVD_DISABLE_SIMD main.cpp bidiagonalization.cpp gkh.cpp -o main_scalar.exe
./main_scalar.exe 20260410
```

On ARM AArch64, compile normally with a NEON-enabled target such as:

```sh
g++ -std=c++11 -O2 -march=armv8-a main.cpp bidiagonalization.cpp gkh.cpp -o main
```
