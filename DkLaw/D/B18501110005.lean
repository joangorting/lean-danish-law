import DkLaw.Basic

namespace DkLaw.D.B18501110005
open DkLaw

def law : Law :=
  ⟨"B18501110005", "/eli/retsinfo/1850/11100", "BEKH",
   "Bekg. ang. en Forandring i adskillige af de med Hensyn til Rettergangsmaaden for Høiesteret foreskrevne Former.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B18501110005
