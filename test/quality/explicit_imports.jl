using ExplicitImports
using VortexCollisions

const NON_PUBLIC_QUALIFIED = (
    :ScaledPlan,  # AbstractFFTs
    :rFFTWPlan,   # FFTW
    :Dataset     # HDF5
)

test_explicit_imports(
    VortexCollisions;
    no_implicit_imports = false,  # package still uses implicit imports
    all_qualified_accesses_are_public = (; ignore = NON_PUBLIC_QUALIFIED)
)
