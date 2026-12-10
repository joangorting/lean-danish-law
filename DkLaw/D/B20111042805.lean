import DkLaw.Basic

namespace DkLaw.D.B20111042805
open DkLaw

def law : Law :=
  ⟨"B20111042805", "/eli/retsinfo/2011/10428", "BEKH",
   "Bestemmelser om moduler til procedurer for vurdering af overensstemmelse, anvendelsesegnethed og EF-verifikation, der skal anvendes i Tekniske Specifikationer for Interoperabilitet (TSI'er)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20111042805
