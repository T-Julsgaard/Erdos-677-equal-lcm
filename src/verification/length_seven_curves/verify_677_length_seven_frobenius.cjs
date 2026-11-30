"use strict";

const { readFileSync } = require("node:fs");
const { join } = require("node:path");

// Each polynomial is monic with coefficients in descending order.
// The nonzero generator cycle verifies primitivity in fieldTables.
const definitions = new Map([
  [11, [[1, 9], [1, 3, 6], [1, 0, 9, 9], [1, 0, 5, 4, 6], [1, 3, 9, 6, 1, 4], [1, 9, 3, 5, 0, 4, 8]]],
  [13, [[1, 11], [1, 2, 6], [1, 6, 9, 6], [1, 4, 7, 8, 2], [1, 12, 8, 8, 6, 2], [1, 6, 5, 5, 10, 0, 2]]],
  [17, [[1, 14], [1, 1, 3], [1, 5, 0, 3], [1, 8, 11, 0, 6], [1, 10, 4, 6, 8, 11], [1, 15, 7, 6, 9, 11, 12]]],
  [19, [[1, 17], [1, 4, 2], [1, 18, 2, 5], [1, 6, 2, 1, 13], [1, 7, 1, 1, 2, 5], [1, 6, 2, 17, 18, 15, 14]]],
]);

function fieldTables(prime, monicPolynomial) {
  const degree = monicPolynomial.length - 1;
  const size = prime ** degree;
  const powers = new Uint32Array(size - 1);
  const logs = new Uint32Array(size);
  const place = size / prime;
  const reductions = Array.from({length: prime}, (_, digit) =>
    monicPolynomial.slice(1).reverse().map(coefficient => (prime**2 - digit * coefficient) % prime));
  let value = 1;
  for (let exponent = 0; exponent < size - 1; exponent++) {
    if (!value || logs[value]) throw new Error("Nonprimitive polynomial");
    powers[exponent] = value;
    logs[value] = exponent + 1;
    const reduction = reductions[Math.floor(value / place)];
    let shifted = (value % place) * prime;
    value = 0;
    let placeValue = 1;
    for (let i = 0; i < degree; i++) {
      value += ((shifted % prime + reduction[i]) % prime) * placeValue;
      shifted = Math.floor(shifted / prime);
      placeValue *= prime;
    }
  }
  if (value !== 1) throw new Error("Generator cycle failed");
  return {powers, logs};
}

function productHistogram(prime, powers, logs, twist) {
  const order = powers.length;
  const histogram = new Uint8Array(order + 1);
  histogram[order] = 1; // x = 0.
  for (let exponent = 0; exponent < order; exponent++) {
    const square = powers[(2 * exponent + twist) % order];
    const constant = square % prime;
    const nonconstant = square - constant;
    const first = logs[nonconstant + (constant + prime - 1) % prime];
    const second = logs[nonconstant + (constant + prime - 4) % prime];
    const third = logs[nonconstant + (constant + prime - 9) % prime];
    const index = first && second && third
      ? (exponent + first + second + third - 3) % order
      : order;
    histogram[index]++;
  }
  return histogram;
}

function equalProductPairs(histogram, shift) {
  const order = histogram.length - 1;
  let count = histogram[order] ** 2;
  let shifted = shift;
  for (let i = 0; i < order; i++) {
    count += histogram[i] * histogram[shifted];
    shifted++;
    if (shifted === order) shifted = 0;
  }
  return count;
}

function countQuotientOrbits(prime, polynomial, cases, degree) {
  const {powers, logs} = fieldTables(prime, polynomial);
  const order = powers.length;
  // The nonsquare twist replaces x^2 by generator*x^2 and y^2 likewise.
  const ordinary = productHistogram(prime, powers, logs, 0);
  const twisted = productHistogram(prime, powers, logs, 1);
  for (const [a, b, counts] of cases) {
    const shift = (logs[b % prime] - logs[a % prime] + order) % order;
    const affine = equalProductPairs(ordinary, shift) + equalProductPairs(twisted, shift);
    if (affine % 2) throw new Error("Inconsistent twist counts");
    const atInfinity = order % 7 ? 1 : (shift % 7 ? 0 : 7);
    if (affine / 2 + atInfinity !== counts[degree - 1]) {
      throw new Error('Point count differs at prime ' + prime + ', degree ' + degree + ', ratio ' + b + '/' + a);
    }
  }
}

const data = readFileSync(join(__dirname, "length_seven_frobenius_data.gp"), "utf8");
const expected = new Map(JSON.parse(data.match(/length_seven_counts = ([\s\S]+);/)[1]));
for (const [prime, polynomials] of definitions) {
  const cases = expected.get(prime);
  for (const [index, polynomial] of polynomials.entries()) {
    countQuotientOrbits(prime, polynomial, cases, index + 1);
  }
  console.log(prime + ": six extension counts reproduced for " + cases.length + " ratios");
}
