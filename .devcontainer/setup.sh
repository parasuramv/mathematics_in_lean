#!/usr/bin/env bash
# Slim Codespaces setup: fetch prebuilt Mathlib files only for the modules
# that the MIL exercise files import (and their dependencies), instead of
# all of Mathlib, so the setup fits on a 4-core (32 GB) codespace disk.
# Never fails, so a problem leaves a working Ubuntu container rather than
# the Alpine recovery container.

echo "Downloading the parts of Mathlib that MIL uses..."
MODULES=(
  Mathlib.Algebra.BigOperators.Ring.List
  Mathlib.Algebra.EuclideanDomain.Basic
  Mathlib.Algebra.Ring.Defs
  Mathlib.Analysis.Calculus.ContDiff.RCLike
  Mathlib.Analysis.Calculus.Deriv.MeanValue
  Mathlib.Analysis.Calculus.Deriv.Pow
  Mathlib.Analysis.Calculus.FDeriv.Prod
  Mathlib.Analysis.Calculus.InverseFunctionTheorem.FDeriv
  Mathlib.Analysis.Calculus.MeanValue
  Mathlib.Analysis.Calculus.Taylor
  Mathlib.Analysis.Complex.Polynomial.Basic
  Mathlib.Analysis.Convolution
  Mathlib.Analysis.Normed.Module.FiniteDimension
  Mathlib.Analysis.Normed.Operator.BanachSteinhaus
  Mathlib.Analysis.SpecialFunctions.Integrals.Basic
  Mathlib.Analysis.SpecialFunctions.Log.Basic
  Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
  Mathlib.Basic.Real.Basic
  Mathlib.Combinatorics.Pigeonhole
  Mathlib.Data.Finset.Max
  Mathlib.Data.Finset.Powerset
  Mathlib.Data.Fintype.BigOperators
  Mathlib.Data.Nat.Factorization.Basic
  Mathlib.Data.Nat.GCD.Basic
  Mathlib.Data.Nat.Prime.Basic
  Mathlib.Data.Set.Function
  Mathlib.Data.ZMod.QuotientRing
  Mathlib.GroupTheory.Perm.Cycle.Concrete
  Mathlib.GroupTheory.Perm.Subgroup
  Mathlib.GroupTheory.PresentedGroup
  Mathlib.GroupTheory.QuotientGroup.Basic
  Mathlib.GroupTheory.Sylow
  Mathlib.LinearAlgebra.Charpoly.Basic
  Mathlib.LinearAlgebra.Complex.FiniteDimensional
  Mathlib.LinearAlgebra.Eigenspace.Minpoly
  Mathlib.LinearAlgebra.Matrix.Determinant.Basic
  Mathlib.MeasureTheory.Function.Jacobian
  Mathlib.MeasureTheory.Integral.Bochner.Basic
  Mathlib.MeasureTheory.Integral.DominatedConvergence
  Mathlib.MeasureTheory.Measure.Lebesgue.Basic
  Mathlib.RingTheory.Ideal.Quotient.Operations
  Mathlib.RingTheory.Localization.Basic
  Mathlib.RingTheory.PrincipalIdealDomain
  Mathlib.Tactic
  Mathlib.Topology.Instances.Real.Lemmas
  Mathlib.Topology.MetricSpace.Basic
  Mathlib.Util.Delaborators
)

if lake exe cache get "${MODULES[@]}"; then
  rm -rf ~/.cache/mathlib   # compressed copies are no longer needed
  if lake build +MIL.Common; then
    echo "Finished setup! Open a file using the Explorer in the top-left of your screen."
    exit 0
  fi
fi

rm -rf ~/.cache/mathlib
echo "Setup did not finish. Check free space with 'df -h /workspaces', then run" >&2
echo "  bash .devcontainer/setup.sh" >&2
echo "in the terminal to retry." >&2
exit 0
