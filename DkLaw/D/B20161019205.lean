import DkLaw.Basic

namespace DkLaw.D.B20161019205
open DkLaw

def law : Law :=
  ⟨"B20161019205", "/eli/retsinfo/2016/10192", "BEKH",
   "Bestemmelser for Færøerne og Grønland om indberetning af visse flyvesikkerhedsmæssige hændelser, som ikke har medført et havari eller en alvorlig hændelse (BL 8-10) Udgave 4, 18. november 2016", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20161019205
