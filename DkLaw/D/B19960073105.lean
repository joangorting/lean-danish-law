import DkLaw.Basic

namespace DkLaw.D.B19960073105
open DkLaw

def law : Law :=
  ⟨"B19960073105", "/eli/lta/1996/731", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om anmeldelser m.v. til Erhvervs- og Selskabsstyrelsen for sparekasser og andelskasser", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19960073105
