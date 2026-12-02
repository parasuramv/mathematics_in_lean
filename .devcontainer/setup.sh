#!/usr/bin/env bash
# Slim Codespaces setup: fetch prebuilt Mathlib files only for the modules
# that the MIL exercise files import (and their dependencies), instead of
# all of Mathlib, so the setup fits on a 4-core (32 GB) codespace disk.
# Never fails, so a problem leaves a working Ubuntu container rather than
# the Alpine recovery container.

echo "Downloading the parts of Mathlib that MIL uses..."
MODULES=(
  Mathlib/Algebra/BigOperators/Ring/List.lean
  Mathlib/Algebra/EuclideanDomain/Basic.lean
  Mathlib/Algebra/Ring/Defs.lean
  Mathlib/Analysis/Calculus/ContDiff/RCLike.lean
  Mathlib/Analysis/Calculus/Deriv/MeanValue.lean
  Mathlib/Analysis/Calculus/Deriv/Pow.lean
  Mathlib/Analysis/Calculus/FDeriv/Prod.lean
  Mathlib/Analysis/Calculus/InverseFunctionTheorem/FDeriv.lean
  Mathlib/Analysis/Calculus/MeanValue.lean
  Mathlib/Analysis/Calculus/Taylor.lean
  Mathlib/Analysis/Complex/Polynomial/Basic.lean
  Mathlib/Analysis/Convolution.lean
  Mathlib/Analysis/Normed/Module/FiniteDimension.lean
  Mathlib/Analysis/Normed/Operator/BanachSteinhaus.lean
  Mathlib/Analysis/SpecialFunctions/Integrals/Basic.lean
  Mathlib/Analysis/SpecialFunctions/Log/Basic.lean
  Mathlib/Analysis/SpecialFunctions/Trigonometric/Deriv.lean
  Mathlib/Basic/Real/Basic.lean
  Mathlib/Combinatorics/Pigeonhole.lean
  Mathlib/Data/Finset/Max.lean
  Mathlib/Data/Finset/Powerset.lean
  Mathlib/Data/Fintype/BigOperators.lean
  Mathlib/Data/Nat/Factorization/Basic.lean
  Mathlib/Data/Nat/GCD/Basic.lean
  Mathlib/Data/Nat/Prime/Basic.lean
  Mathlib/Data/Set/Function.lean
  Mathlib/Data/ZMod/QuotientRing.lean
  Mathlib/GroupTheory/Perm/Cycle/Concrete.lean
  Mathlib/GroupTheory/Perm/Subgroup.lean
  Mathlib/GroupTheory/PresentedGroup.lean
  Mathlib/GroupTheory/QuotientGroup/Basic.lean
  Mathlib/GroupTheory/Sylow.lean
  Mathlib/LinearAlgebra/Charpoly/Basic.lean
  Mathlib/LinearAlgebra/Complex/FiniteDimensional.lean
  Mathlib/LinearAlgebra/Eigenspace/Minpoly.lean
  Mathlib/LinearAlgebra/Matrix/Determinant/Basic.lean
  Mathlib/MeasureTheory/Function/Jacobian.lean
  Mathlib/MeasureTheory/Integral/Bochner/Basic.lean
  Mathlib/MeasureTheory/Integral/DominatedConvergence.lean
  Mathlib/MeasureTheory/Measure/Lebesgue/Basic.lean
  Mathlib/RingTheory/Ideal/Quotient/Operations.lean
  Mathlib/RingTheory/Localization/Basic.lean
  Mathlib/RingTheory/PrincipalIdealDomain.lean
  Mathlib/Tactic.lean
  Mathlib/Topology/Instances/Real/Lemmas.lean
  Mathlib/Topology/MetricSpace/Basic.lean
  Mathlib/Util/Delaborators.lean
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
